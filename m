From: "Snarpix" <Snarpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python env: pip behaves as if in a virtualenv when it isn't
Date: Sun, 08 Jun 2025 16:35:39 +0000
Message-ID: <201037.c2954166749@nixpkgs.nixlore.dev>
In-Reply-To: <201037@nixpkgs.nixlore.dev>
References: <201037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201037#issuecomment-2954166749
X-GitHub-Login: Snarpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ran into this issue recently, with vscode esp-idf extension.
Since `site.prefix != site.base_prefix` is the Python way to check for venv([docs](https://docs.python.org/3/library/venv.html)), I assume this should be fixed in Nixpkgs.
We might set the sys.base_exec_prefix as well

So the "correct" workaround is to create python patching overlay, with path that the issue author suggested.
But that causes python to recompile, which takes too long.

I have managed to created this horrific abomination overlay, that fixes the issue for me, and do not cause the python rebuild.

  Overlay that creates python env with extra packages, which is not detected as venv
```
    (
      let
        patchBuildEnv =
          prevBuildEnv: finalPython:
          prevBuildEnv.overrideAttrs (
            finalAttrs: previousAttrs: {
              postBuild =
                previousAttrs.postBuild
                + ''
                  SITE_PACKAGES_PATH="$out/${finalPython.sitePackages}"
                  cp -L "$(readlink -f "$SITE_PACKAGES_PATH/sitecustomize.py")" "$SITE_PACKAGES_PATH/tmpfile"
                  rm "$SITE_PACKAGES_PATH/sitecustomize.py" 
                  mv "$SITE_PACKAGES_PATH/tmpfile" "$SITE_PACKAGES_PATH/sitecustomize.py"
                  sed -i -e 's/sys.prefix = sys.exec_prefix = prefix/sys.prefix = sys.exec_prefix = sys.base_prefix = prefix/' "$SITE_PACKAGES_PATH/sitecustomize.py"
                '';
            }
          );
        patchWithPackages =
          finalPython:
          (
            f:
            let
              packages = f finalPython.pkgs;
            in
            finalPython.buildEnv.override {
              extraLibs = packages;
              makeWrapperArgs = [
                ''--set PYTHONPATH "$out/${finalPython.sitePackages}"''
              ];
            }
          );
      in
      final: prev: {
        python312_not_detected_as_venv =
          (prev.python312.overrideAttrs (
            finalAttrs: previousAttrs: {
              passthru = previousAttrs.passthru // {
                buildEnv = patchBuildEnv previousAttrs.passthru.buildEnv final.python312_not_detected_as_venv;
                withPackages = patchWithPackages final.python312_not_detected_as_venv;
              };
            }
          )).override
            {
              self = final.python312_not_detected_as_venv;
            };
      }
    )
```
