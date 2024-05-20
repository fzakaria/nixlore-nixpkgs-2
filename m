From: "janonymousm" <janonymousm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabnine-nvim
Date: Mon, 20 May 2024 20:08:25 +0000
Message-ID: <240176.c2121124861@nixpkgs.nixlore.dev>
In-Reply-To: <240176@nixpkgs.nixlore.dev>
References: <240176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240176#issuecomment-2121124861
X-GitHub-Login: janonymousm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until a package is available, you can add it to your configuration yourself, but beware, my solution is somewhat ugly.
```nix
programs.neovim.plugins =
  with pkgs.vimPlugins;
  let
    tabnine-nvim = pkgs.vimUtils.buildVimPlugin {
      name = "tabnine-nvim";
      src = pkgs.fetchFromGitHub {
        owner = "codota";
        repo = "tabnine-nvim";
        rev = "a9baab62d29f1696f475ef3597e061f0920c9077";
        sha256 = "sha256-D0fKeppxM59NMNeXpGa5AfPcpbGMwGCZkM9IQ2NgcwY=";
      };
      buildInputs = [
        pkgs.tabnine
        pkgs.semver-lua
      ];
      buildPhase = ''
        patchShebangs .
  
        # Determine the Tabnine version and target platform
        version=${pkgs.tabnine.version}
        platform=${pkgs.tabnine.platform}
  
        # Create the expected directory structure
        mkdir -p binaries/$version/$platform
        cp ${pkgs.tabnine}/bin/* binaries/$version/$platform
  
        # Make the binaries executable
        chmod +x binaries/$version/$platform/*
  
        # Add semver.lua to the correct location
        cp ${pkgs.semver-lua}/semver.lua ./lua/tabnine/third_party/semver/
      '';
    };
  in
  [
    tabnine-nvim
  ];
```
_Note: I use Home Manager and you should likely use the latest version of the plugin. Also, the `semver-lua` package is an overlay, because I couldn't find it:
```nix
self: super:
let
  version = "1.2.1";
in
{
  semver-lua = super.pkgs.stdenv.mkDerivation {
    pname = "semver-lua";
    version = "v${version}";

    src = super.fetchFromGitHub {
      owner = "kikito";
      repo = "semver.lua";
      rev = "v${version}";
      hash = "sha256-S0Rn6/FR/Dt+GtHZtEv1Ad1/6B4Abep6IBot887BRuc=";
    };
    installPhase = ''
      runHook preInstall
      install -Dm755 semver.lua $out/semver.lua
      runHook postInstall
    '';
  };
}
```
