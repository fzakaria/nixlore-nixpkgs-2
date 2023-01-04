From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Wed, 04 Jan 2023 09:09:23 +0000
Message-ID: <208379.c1370651818@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1370651818
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` nix
{
  description = "try out ImageView using julia2nix";
  inputs.flake-utils.url = "github:numtide/flake-utils";
  inputs.nixpkgs.url = "github:fedeinthemix/nixpkgs/wip-julia-build-system";
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = nixpkgs.legacyPackages.${system};
      fixpkgs = pkg:
        if pkgs.lib.strings.hasInfix "Gtk" pkg.pname || pkg.pname == "ImageView" then pkg // { preBuild = ''export NIX_JULIA_PRECMD=${pkgs.xvfb_run}/bin/xvfb-run''; }
        else pkg;
    in {
      devShell = pkgs.mkShell {
        nativeBuildInputs = [ ((pkgs.julia-bin.withPackages
          (ps: [ ])
          (ps: map fixpkgs (import ./env.nix {juliaPkgs = ps; inherit (pkgs) fetchurl; }))
          ).overrideAttrs (o: {
            nativeBuildInputs = o.nativeBuildInputs ++ [ pkgs.wrapGAppsHook ];
            dontWrapGApps = true;
            postBuild = with pkgs.lib.strings; ''
              ${removeSuffix "\n" o.postBuild} \
              "''${gappsWrapperArgs[@]}"
            '';
          })) ];
      };
    });
}
```
I think it might be the missing wrapper with this I can open an image and then zoom, click and move in the frame (all in gnome wayland). For this it might be worth it to have an argument that toggles whether the gappsWrapperArgs should be added to the julia wrapper. (Maybe a package could say it needs gtk and thereby enable the wrapper args)

Additionally, do you think it would be possible to implement pre-compilation without using Pkgs, maybe by using each pkg once in the build script?

Also, I think it would be nice if julia2nix had a toggle to make the file an importable function, right now I use
```
      echo '{ juliaPkgs, fetchurl }:' > ./env.nix
      echo 'with juliaPkgs;' >> ./env.nix
      julia2nix ImageView >> ./env.nix
```
