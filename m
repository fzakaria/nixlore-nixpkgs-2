From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tutanota: unexpected error
Date: Thu, 20 Apr 2023 07:16:34 +0000
Message-ID: <221379.c1515829779@nixpkgs.nixlore.dev>
In-Reply-To: <221379@nixpkgs.nixlore.dev>
References: <221379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221379#issuecomment-1515829779
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I am reopening this because in between I updated my whole system to unstable and I get this error again. I also tried in a VM freshly installed snowflakeos and installed tutanota-desktop from `nix profile install github:WolfgangAukang/nixpkgs/tutanota-fix#tutanota-desktop` to get the fix for libstdc++.so, to get the same error. There is an additionnal line in the error message now that I had not put in the original issue post:
```
[ApplicationWindow] closing offline db for LwrSqi5----2
[2023-04-20T07:15:17.994Z] unhandled rejection
[2023-04-20T07:15:17.994Z] unexpected error: Error: Module did not self-register: '/nix/store/59syw33qiy276nsb24dj3ci4b7ywz4y8-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node'.
    at process.func [as dlopen] (node:electron/js2c/asar_bundle:2:1822)
    at Module._extensions..node (node:internal/modules/cjs/loader:1326:18)
    at Object.func [as .node] (node:electron/js2c/asar_bundle:2:2049)
    at Module.load (node:internal/modules/cjs/loader:1096:32)
    at Module._load (node:internal/modules/cjs/loader:937:12)
    at f._load (node:electron/js2c/asar_bundle:2:13330)
    at Module.require (node:internal/modules/cjs/loader:1120:19)
    at require (node:internal/modules/cjs/helpers:103:18)
    at new Au (/nix/store/59syw33qiy276nsb24dj3ci4b7ywz4y8-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:131802)
    at Nu.openDb (/nix/store/59syw33qiy276nsb24dj3ci4b7ywz4y8-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:137406) {
  code: 'ERR_DLOPEN_FAILED'
}
```
ERR_DLOPEN_FAILED suggests some missing library?
