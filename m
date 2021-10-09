From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sat, 09 Oct 2021 19:06:38 +0000
Message-ID: <140921.rc725524723@nixpkgs.nixlore.dev>
In-Reply-To: <140921.rc725463503@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.rc725463503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725524723
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +    sed -e "s|/PATH|$out|g" -i $out/share/applications/${pname}.desktop
>  
> -  extraInstallCommands = ''
> -    mv $out/bin/${name} $out/bin/${pname}
> +    makeWrapper ${electron}/bin/electron \
> +      $out/bin/tutanota-desktop \
> +      --add-flags $out/share/${pname}/resources/app.asar \
> +      --run "mkdir /tmp/tutanota" \

If you mean the `/tmp/tutanota` directory, this is mandatory for the application to work, and should be in this name. If this is not created each time the app is executed (when the application starts, it removes the directory), the app won't start, as shown below:
```
·> tutanota-desktop
the monkey has been patched
(node:79767) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
version:   3.88.4
(node:79767) [DEP0147] DeprecationWarning: In future versions of Node.js, fs.rmdir(path, { recursive: true }) will be removed. Use fs.rm(path, { recursive: true }) instead
(node:79767) UnhandledPromiseRejectionWarning: Error: ENOENT: no such file or directory, stat '/tmp/tutanota'
    at statSync (node:fs:1526:3)
    at Object.e.statSync (node:electron/js2c/asar_bundle:5:4527)
    at __node_internal_ (node:internal/fs/utils:767:8)
    at rmdirSync (node:fs:1146:15)
    at wc.deleteTutanotaTempDirectory (/nix/store/r2jzyni512wp8cdhca0wyg4gcm3hz2zz-tutanota-desktop-3.88.4/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:236348)
    at /nix/store/r2jzyni512wp8cdhca0wyg4gcm3hz2zz-tutanota-desktop-3.88.4/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:338473
    at processTicksAndRejections (node:internal/process/task_queues:96:5)
(node:79767) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)
config up to date
[79803:1009/142820.383376:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
```

If you mean the `app.asar`, this seems to be mandatory for Electron apps. Without it, it does not work.
