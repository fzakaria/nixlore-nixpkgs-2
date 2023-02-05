From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode: cannot open terminal (posix_spawn failed: Permission denied)
Date: Sun, 05 Feb 2023 00:06:53 +0000
Message-ID: <214617.c1416880946@nixpkgs.nixlore.dev>
In-Reply-To: <214617@nixpkgs.nixlore.dev>
References: <214617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214617#issuecomment-1416880946
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an expression that seems to work for me in the mean time.

```nix
vscode.overrideAttrs (finalAttrs: previousAttrs: {
  installPhase = previousAttrs.installPhase + ''
    chmod +x $out/lib/vscode/resources/app/node_modules/node-pty/build/Release/spawn-helper
    chmod +x $out/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/spawn-helper
  '';
})
```

(note: this is a horrible way to patch nix packages and you shouldn't use this, I don't know what i'm doing)

Note that I've added exec permissions to both `node_modules` and `ndoe_modules.asar.unpacked` variants, but it seems that the asar one already has those.

```bash
$ ls -l $(find /nix/store/niz86m85pdkzhwark0kvms3a693d22fb-vscode-1.75.0 -name "spawn-helper")         
-r-xr-xr-x 1 root root 39584  1 janv.  1970 /nix/store/niz86m85pdkzhwark0kvms3a693d22fb-vscode-1.75.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/spawn-helper
-r--r--r-- 1 root root 39584  1 janv.  1970 /nix/store/niz86m85pdkzhwark0kvms3a693d22fb-vscode-1.75.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/spawn-helper
```
