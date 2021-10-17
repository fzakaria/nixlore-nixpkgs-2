From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [pkgs.clapper] JS ERROR: Error: Requiring Soup, version 2.4:
Date: Sun, 17 Oct 2021 02:29:10 +0000
Message-ID: <141937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141937
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pkgs.clapper` (init 0.4 version) cannot start, shows log and exit with code 1.
Here is the full log:
```````
(.com.github.rafostar.Clapper-wrapped:115725): Gjs-CRITICAL **: 10:24:13.181: JS ERROR: Error: Requiring Soup, version 2.4: Typelib file for namespace 'Soup', version '2.4' not found
@/nix/store/x9fvn8b614lg6xmdc259q6cx9crbrqpx-clapper-0.4.0/share/com.github.rafostar.Clapper/src/youtube.js:1:32
@/nix/store/x9fvn8b614lg6xmdc259q6cx9crbrqpx-clapper-0.4.0/share/com.github.rafostar.Clapper/src/player.js:5:17
@/nix/store/x9fvn8b614lg6xmdc259q6cx9crbrqpx-clapper-0.4.0/share/com.github.rafostar.Clapper/src/widget.js:6:20
@/nix/store/x9fvn8b614lg6xmdc259q6cx9crbrqpx-clapper-0.4.0/share/com.github.rafostar.Clapper/src/app.js:3:20
@/nix/store/x9fvn8b614lg6xmdc259q6cx9crbrqpx-clapper-0.4.0/share/com.github.rafostar.Clapper/src/main.js:12:17
@/nix/store/x9fvn8b614lg6xmdc259q6cx9crbrqpx-clapper-0.4.0/bin/.com.github.rafostar.Clapper-wrapped:9:1


(.com.github.rafostar.Clapper-wrapped:115725): Gjs-CRITICAL **: 10:24:13.181: Script /nix/store/x9fvn8b614lg6xmdc259q6cx9crbrqpx-clapper-0.4.0/bin/.com.github.rafostar.Clapper-wrapped threw an exception
```````

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the package. (nix-shell -p clapper)
2. Try to start it. (clapper)
3. It shows error and exit with code 1.

### Additional context
I checkout the package in nixpkgs: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/video/clapper/default.nix
It seems missing a build deps `appstream-glib` & a runtime deps libsoup.
Add them together to buildInputs fixes this issues.
If the mantainer agrees, I can do a PR : )

### Notify maintainers
@tomfitzhenry 

### Metadata
```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.10, NixOS, 21.05.20211015.83667ff (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"agenix, nixos-21.05.3761.93ca5ab64f7, nixos-hardware, nixos-unstable-21.11pre322215.9bf75dd50b7"`
 - channels(vanilla): `"home-manager, nixpkgs-21.11pre322215.9bf75dd50b7"`
 - nixpkgs: `/home/vanilla/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141937
