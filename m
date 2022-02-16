From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice + Langtool plugin: java.lang.NoClassDefFoundError: java/util/logging/Logger
Date: Wed, 16 Feb 2022 11:08:09 +0000
Message-ID: <160315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160315
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `libreoffice-fresh` with the [Languagetool plugin](https://extensions.libreoffice.org/en/extensions/show/languagetool) I get the following error.

![image](https://user-images.githubusercontent.com/5932804/154251284-b983c013-0748-4df4-b20b-34e2ab19e406.png)

I'm assuming this is caused by the following code. Since it doesn't include the `java.logging` module.

https://github.com/NixOS/nixpkgs/blob/a03ae0e6d078cfdbb8404c3bff3622bd4e2f1c57/pkgs/applications/office/libreoffice/default.nix#L27-L29

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `libreoffice-fresh`
1. Install the [Languagetool plugin](https://extensions.libreoffice.org/en/extensions/show/languagetool)
1. Try to open Libreoffice Writer

### Expected behavior

The Languagetool plugin doesn't cause a runtime error.

### Notify maintainers

@Ma27 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.99, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160315
