From: "osmano807" <osmano807@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: daisyui
Date: Mon, 12 Feb 2024 21:08:13 +0000
Message-ID: <247043.c1939584665@nixpkgs.nixlore.dev>
In-Reply-To: <247043@nixpkgs.nixlore.dev>
References: <247043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247043#issuecomment-1939584665
X-GitHub-Login: osmano807
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resorted to generating a lockfile with
```
npm i --package-lock-only
```

and creating a daisyui package inside my project flake.nix using a random nixpkgs package as basis, overriding tailwindcss like above.

Something like this:

```
packages.tailwindCss = pkgs.nodePackages.tailwindcss.overrideAttrs (oa: {
          plugins = [
            pkgs.nodePackages."@tailwindcss/aspect-ratio"
            pkgs.nodePackages."@tailwindcss/forms"
            pkgs.nodePackages."@tailwindcss/language-server"
            pkgs.nodePackages."@tailwindcss/line-clamp"
            pkgs.nodePackages."@tailwindcss/typography"
            self'.packages.daisyui
          ];
        });

 packages.daisyui = pkgs.buildNpmPackage rec {
          pname = "daisyui";
          version = "4.6.3";

          src = pkgs.fetchFromGitHub {
            owner = "saadeghi";
            repo = pname;
            rev = "v${version}";
            hash = "sha256-O1YZF2mMNWnoj6sRrbQKJBTqlQ+NIcpZf0kawDDeVxM=";
          };

          npmDepsHash = "sha256-hbcgdk4Q9pf/Pif/zVyxEtYUspKhYkd8OUi73LG88nw=";

          # use generated package-lock.json as upstream does not provide one
          postPatch = ''
            cp ${./daisyui-package-lock.json} ./package-lock.json
          '';

          # The prepack script runs the build script, which we'd rather do in the build phase.
          npmPackFlags = ["--ignore-scripts"];

          NODE_OPTIONS = "--openssl-legacy-provider";

          meta = with lib; {
            description = "A free and open-source Tailwind CSS component library ";
            homepage = "https://daisyui.com/";
            license = licenses.mit;
          };
        };
```
And using `self'.packages.tailwindCss` as a nativeBuildInputs for mkShell
