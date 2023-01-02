From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shim: init at 15.7
Date: Mon, 02 Jan 2023 22:46:34 +0000
Message-ID: <208808.rc1060204567@nixpkgs.nixlore.dev>
In-Reply-To: <208808.rc1060202234@nixpkgs.nixlore.dev>
References: <208808@nixpkgs.nixlore.dev> <208808.rc1060202234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208808#discussion_r1060204567
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shim/default.nix b/pkgs/tools/misc/shim/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, fetchFromGitHub, lib, elfutils, vendorCertFile ? null
> +, defaultLoader ? null, ... }:
> +
> +let
> +  gnu-efi-src = fetchFromGitHub {

not entirely sure how you could use it an a passthru, but otherwise I just rewrote it so you could override it like:
```
shim-unsigned.overrideAttrs(old: {
  gnu_efi_src = fetchFromGitHub {
    owner = "rhboot";
    repo = "gnu-efi";
    rev = "c2102ae05917d81ffc7b854003415e575fc90764";
    hash = "sha256-+LTTfpnQrLBt1cqsipTDEc/wZU8SRwHQz8pfovxZU/0=";
  };
})
```
