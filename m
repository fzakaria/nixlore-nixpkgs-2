From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 11:07:07 +0000
Message-ID: <243995.rc1266615022@nixpkgs.nixlore.dev>
In-Reply-To: <243995.patch.5750660f2562@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.patch.5750660f2562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266615022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/gpg-keyring.nix b/nixos/tests/common/gpg-keyring.nix
> @@ -0,0 +1,21 @@
> +{ pkgs, ... }:
> +
> +pkgs.runCommand "gpg-keyring" { buildInputs = [ pkgs.gnupg ]; } ''

```suggestion
pkgs.runCommand "gpg-keyring" {
  nativeBuildInputs = [ pkgs.gnupg ];
} ''
```
