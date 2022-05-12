From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Package only built component units
Date: Thu, 12 May 2022 11:16:53 +0000
Message-ID: <172652.rc871257710@nixpkgs.nixlore.dev>
In-Reply-To: <172652.rc871173140@nixpkgs.nixlore.dev>
References: <172652@nixpkgs.nixlore.dev> <172652.rc871173140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172652#discussion_r871257710
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -35,7 +35,7 @@ let
>        "nss-lookup.target"
>        "nss-user-lookup.target"
>        "time-sync.target"
> -    ] ++ (optionals cfg.package.withCryptsetup [
> +    ] ++ (optionals systemd.withCryptsetup [

https://github.com/NixOS/nixpkgs/blob/1118c797cf4fbb184030d4190e2e3eb42df67fc4/nixos/modules/system/boot/systemd.nix#L11

`cfg.package` and `systemd` are the same, or am I missing something?
