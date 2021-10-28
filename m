From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.88.4 -> 3.89.5
Date: Thu, 28 Oct 2021 13:52:10 +0000
Message-ID: <143378.c953866333@nixpkgs.nixlore.dev>
In-Reply-To: <143378@nixpkgs.nixlore.dev>
References: <143378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143378#issuecomment-953866333
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-143378]$ ./results/tutanota-desktop/bin/tutanota-desktop
the monkey has been patched
(node:11296) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use
 the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
version:   3.89.5
(node:11296) [DEP0147] DeprecationWarning: In future versions of Node.js, fs.rmdir(path, { recursive: true }) will
 be removed. Use fs.rm(path, { recursive: true }) instead
(node:11296) UnhandledPromiseRejectionWarning: Error: ENOENT: no such file or directory, stat '/run/user/1000/tuta
nota'
    at statSync (node:fs:1526:3)
    at Object.e.statSync (node:electron/js2c/asar_bundle:5:4527)
    at __node_internal_ (node:internal/fs/utils:767:8)
    at rmdirSync (node:fs:1146:15)
    at Pc.deleteTutanotaTempDirectory (/nix/store/hhaygbkmh9gv8nyafmiszwc6z8nb7dxm-tutanota-desktop-3.89.5/share/t
utanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:234453)
    at /nix/store/hhaygbkmh9gv8nyafmiszwc6z8nb7dxm-tutanota-desktop-3.89.5/share/tutanota-desktop/resources/app.as
ar/desktop/DesktopMain.js:13:336913
```

Weirdly, this only happens if I run it from the nixpkgs-review context. If I adapt it by myself on my nixpkgs fork or through an overlay, it works as intended (error regarding nonexisting `/run/user/1000/tutanota` does not happen).
