From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Package only built component units
Date: Thu, 12 May 2022 09:38:48 +0000
Message-ID: <172652.rc871173140@nixpkgs.nixlore.dev>
In-Reply-To: <172652.patch.cbcc746f8f52@nixpkgs.nixlore.dev>
References: <172652@nixpkgs.nixlore.dev> <172652.patch.cbcc746f8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172652#discussion_r871173140
X-GitHub-Login: flokli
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

Shouldn't this all stay `cfg.package`, if you set `systemd.package` to something with/without a feature enabled?

I'd assume we only want to add the cryptsetup unit files to our system if the systemd we configured the system with has cryptsetup support enabled.
