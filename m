From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: upstream fix for macOS Big Sur (or newer) quartz crash
Date: Sun, 17 Jul 2022 18:01:06 +0000
Message-ID: <181815.c1186581354@nixpkgs.nixlore.dev>
In-Reply-To: <181815@nixpkgs.nixlore.dev>
References: <181815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181815#issuecomment-1186581354
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, somehow I buried the flake that I tested with in the middle of the test checklist.

Here is the flake I used to test with
Run `nix develop -c xournalpp`
```nix
{
  inputs.flake-utils.url = "github:numtide/flake-utils/v1.0.0";

  outputs = { self, nixpkgs, flake-utils, xournalpp_src }: (
    {
      overlays = {
        default = final: prev: {
          cairo = prev.cairo.overrideAttrs (attrs: {
            patches = attrs.patches ++ [ ./patch-cairo-quartz-surfaces.diff ];
          });
          xournalpp = prev.xournalpp.overrideAttrs (attrs: {
            meta = {};
	    nativeBuildInputs = attrs.nativeBuildInputs ++ [ final.ninja ];
            cmakeFlags = (attrs.cmakeFlags or []) ++ ["-DCMAKE_DISABLE_FIND_PACKAGE_X11=on"];
          }); 
        };
      };
    } //
    (flake-utils.lib.eachDefaultSystem (system:
    let pkgs = import nixpkgs {
      inherit system;
      overlays = [ self.overlays.default ];
    };
    in
    {
      packages = flake-utils.lib.flattenTree {
        xournalpp = pkgs.xournalpp;
        cairo = pkgs.cairo;
        default = pkgs.xournalpp;
      };
      devShells = flake-utils.lib.flattenTree {
        default = pkgs.mkShell {
          nativeBuildInputs = with pkgs; [
            xournalpp hicolor-icon-theme gnome.adwaita-icon-theme
          ];
        };
      };
    }))
  );
}
```
You have to add `-DCMAKE_DISABLE_FIND_PACKAGE_X11=on` to the xournalpp `cmakeFlags` to get it to build.

Unfortunately, I was unable to build the obvious other candidate packages that I could think of (gimp and inkscape).
