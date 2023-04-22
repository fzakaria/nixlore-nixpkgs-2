From: "fl0werpowers" <fl0werpowers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vscode crashes on Aarch64/Apple Silicon
Date: Sat, 22 Apr 2023 14:14:30 +0000
Message-ID: <195153.c1518669709@nixpkgs.nixlore.dev>
In-Reply-To: <195153@nixpkgs.nixlore.dev>
References: <195153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195153#issuecomment-1518669709
X-GitHub-Login: fl0werpowers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug likely happened due to lack of support of 16K pages in Chromium, as mentioned in [initial Asahi Linux release post](https://asahilinux.org/2022/03/asahi-linux-alpha-release/). This bug [was fixed upstream](https://bugs.chromium.org/p/chromium/issues/detail?id=1301788), and in my tests VSCode opens just fine.

Here's my metadata:

```
[vibe@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.2.0-asahi, NixOS, 23.05 (Stoat), 23.05pre475225.645bc49f34f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(vibe): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
