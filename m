From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20210127 -> 20210412
Date: Thu, 13 May 2021 07:13:57 +0000
Message-ID: <122103.c840368856@nixpkgs.nixlore.dev>
In-Reply-To: <122103@nixpkgs.nixlore.dev>
References: <122103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122103#issuecomment-840368856
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mkg20001 This commit will also need to be rebased against master. The recent rename of gnome3 -> gnome will result in a successful, but incorrect merge to master that will fail to build. #122107.

Yes, building against the latest unstable-small, gives me the following (pulling this in as a patch).

```
building '/nix/store/6vxgxmbza8yczp2ikid06c0gfi5aj2v2-pkgs-unstable-patched.drv'...
unpacking sources
unpacking source archive /nix/store/iv7g7xdvxh4wjzwn1pv0fvi138kkfy1i-nixpkgs-src
source root is nixpkgs-src
patching sources
applying patch /nix/store/7hswywzaqprvimxlfyzpng7626h8n61r-122103.patch
patching file pkgs/data/themes/arc/default.nix
Hunk #1 succeeded at 1 with fuzz 1.
installing
trace: warning: The option `services.gnome3.gnome-keyring.enable' defined in `/state/home/projects/nixos/nixus-setup/config/machines/eos/work-from-home.nix' has been renamed to `services.gnome.gnome-keyring.enable'.
error: undefined variable 'gnome3' at /nix/store/nx504r7z183adr3slgnkl196j65bkgf5-pkgs-unstable-patched/pkgs/data/themes/arc/default.nix:36:5
(use '--show-trace' to show detailed location information)
```
