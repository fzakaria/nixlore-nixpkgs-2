From: "hcur" <hcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tutanota: unexpected error
Date: Fri, 11 Aug 2023 21:09:04 +0000
Message-ID: <221379.c1675404898@nixpkgs.nixlore.dev>
In-Reply-To: <221379@nixpkgs.nixlore.dev>
References: <221379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221379#issuecomment-1675404898
X-GitHub-Login: hcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this too; the "show more" button seen in the screenshot above lists this:

```
Feedback v3.113.3 - Error - UNKNOWN - linux
 Client: linux
 Type: UNKNOWN
 Tutanota version: 3.113.3
 Timestamp (UTC): Fri, 11 Aug 2023 20:59:16 GMT
 User agent:
Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) tutanota-desktop/3.113.3 Chrome/114.0.5735.106 Electron/25.1.1 Safari/537.36
Error
 Error message: Module did not self-register: '/nix/store/4r12079zc5caalyf2pxkdvlqa923c6ry-tutanota-desktop-3.113.3/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node'.
Stacktrace: 
Error: Module did not self-register: '/nix/store/4r12079zc5caalyf2pxkdvlqa923c6ry-tutanota-desktop-3.113.3/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node'.
    at process.func [as dlopen] (node:electron/js2c/asar_bundle:2:1822)
    at Module._extensions..node (node:internal/modules/cjs/loader:1354:18)
    at Object.func [as .node] (node:electron/js2c/asar_bundle:2:2049)
    at Module.load (node:internal/modules/cjs/loader:1124:32)
    at Module._load (node:internal/modules/cjs/loader:965:12)
    at f._load (node:electron/js2c/asar_bundle:2:13330)
    at Module.require (node:internal/modules/cjs/loader:1148:19)
    at require (node:internal/modules/cjs/helpers:110:18)
    at new ou (/nix/store/4r12079zc5caalyf2pxkdvlqa923c6ry-tutanota-desktop-3.113.3/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:125867)
    at fu.openDb (/nix/store/4r12079zc5caalyf2pxkdvlqa923c6ry-tutanota-desktop-3.113.3/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:137889)
```

which at a glance is the same error the parent comment got, albeit a slight change in version.

```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.11 (Tapir), 23.11.20230531.9cfaa8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

My home-manager and my nixpkgs use the unstable channel; most recently I bumped my flake versions about a month ago. (I just recently installed tutanota.) I can update them and report back if something changes.
