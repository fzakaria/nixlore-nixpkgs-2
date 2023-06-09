From: "MarSoft" <MarSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Moonraker and optional runtime dependencies
Date: Fri, 09 Jun 2023 12:23:22 +0000
Message-ID: <236834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236834
X-GitHub-Login: MarSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[Moonraker](https://moonraker.readthedocs.io/en/latest) uses GPIO pins for some features, e.g. when running on Raspberry Pi. For supporting this, Moonraker requires `gpiod` Python module provided by `libgpiod` package.
For instance, when using `gpio` pins for `power` section, it tries to load `gpiod` module provided by `libgpiod` Python package.

Also there is a [bug in Moonraker itself](https://github.com/Arksine/moonraker/issues/669) which prevents Moonraker from finding the `gpiod` module if there is no `/usr/lib/python3*` directory; I've added a patch for it, but the fix is already in the upstream `master` branch.

I could not find a "correct" way to make an additional Python package visible for Moonraker. I tried nix overlays with `propagatedBuildInputs` and some other approaches, but nothing worked.
Here is the working workaround I'm currently using, but it looks like a dirty hack <del>and takes much time to build for the first time</del> _(fixed: use `finalPy.libgpiod` rather than `prevPy.libgpiod`)_:
```
  nixpkgs.overlays = [(final: prev: {
    moonraker = (prev.moonraker.override {
      python3 = prev.python3.override {
        packageOverrides = finalPy: prevPy: {
          # extend build inputs for jinja2 which is a dependency of Moonraker; this way Moonraker will get libgpiod, too.
          jinja2 = prevPy.jinja2.overridePythonAttrs (oldAttrs: {
            propagatedBuildInputs = [ finalPy.libgpiod ] ++ oldAttrs.propagatedBuildInputs;
          });
        };
      };
    }).overrideAttrs (old: {
      # fix Arksine/moonraker#669
      patches = (old.patches or []) ++ [
        (builtins.toFile "fixMoonraker.patch" '' 
--- a/moonraker/utils.py      1970-01-01 00:00:01.000000000 +0000 
+++ b/moonraker/utils.py      1970-01-01 00:00:01.000000000 +0000 
@@ -40,6 +40,7 @@ 
 MOONRAKER_PATH = str(pathlib.Path(__file__).parent.parent.resolve()) 
 SYS_MOD_PATHS = glob.glob("/usr/lib/python3*/dist-packages") 
 SYS_MOD_PATHS += glob.glob("/usr/lib/python3*/site-packages") 
+SYS_MOD_PATHS.append('/dev/null') 
 
 class ServerError(Exception): 
      def __init__(self, message: str, status_code: int = 400) -> None: 
        '')
      ];
    });
  })]
```
Which is the correct way to inject additional dependencies to `pkgs.moonraker` itself? Overriding `propagatedBuildInputs` for `pkgs.moonraker` did not work for me.

Also, we should probably include an option in `services.moonraker`, like `services.moonraker.useGpiod` which will inject that dependency to `pkgs.moonraker` using the correct approach, whatever it is?

### Notify maintainers

@zhaofengli @cab404 @vtuan10

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.419.3a70dd92993`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05.419.3a70dd92993, unstable-23.11pre489472.5e871d8aa6f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236834
