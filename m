From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imagemagick is missing ghostscript dependency: sh: gs: command not found
Date: Mon, 20 Sep 2021 12:07:57 +0000
Message-ID: <138638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138638
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

convert cannot find ghostscript

### Reproduce

i have `imagemagick` installed via `/etc/nixos/configuration.nix`

`ghostscript` is not installed

```console
[user@system:~]$ convert some-pdf-file.pdf -contrast-stretch 2%x20% output.pdf

sh: gs: command not found
convert: FailedToExecuteCommand `'gs' [...]
```

(is this intentional ...?)

### Workaround

install `ghostscript` globally

### Notify maintainers
@erictapen @dotlambda

### Files
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/ImageMagick/7.0.nix

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre312335.8d8a28b47b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138638
