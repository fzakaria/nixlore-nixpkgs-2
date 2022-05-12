From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Package only built component units
Date: Thu, 12 May 2022 11:29:49 +0000
Message-ID: <172652.rc871267607@nixpkgs.nixlore.dev>
In-Reply-To: <172652.rc871173140@nixpkgs.nixlore.dev>
References: <172652@nixpkgs.nixlore.dev> <172652.rc871173140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172652#discussion_r871267607
X-GitHub-Login: arianvp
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

Nope you're right. Think @flokli was confused with `pkgs.systemd`
