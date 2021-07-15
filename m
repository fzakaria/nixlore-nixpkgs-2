From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: cleanup
Date: Thu, 15 Jul 2021 22:52:23 +0000
Message-ID: <130317.rc670854602@nixpkgs.nixlore.dev>
In-Reply-To: <130317.patch.6d1dd6af0420@nixpkgs.nixlore.dev>
References: <130317@nixpkgs.nixlore.dev> <130317.patch.6d1dd6af0420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130317#discussion_r670854602
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero/default.nix b/pkgs/applications/blockchains/monero/default.nix
> @@ -5,16 +5,11 @@
> [...]
>  , CoreData, IOKit, PCSC
>  , trezorSupport ? true
> -,   libusb1  ? null
> -,   protobuf ? null
> -,   python3  ? null
> +, libusb1
> +, protobuf
> +, python3

Maybe these can become a single line to indicate these are optional dependecies for Trezor support?

```
, trezorSupport ? true, libusb1, protobuf, python3
```
