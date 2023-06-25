From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: use nss matching firefox so that firefox works inside FHSEnv
Date: Sun, 25 Jun 2023 10:42:57 +0000
Message-ID: <239292.rc1241127797@nixpkgs.nixlore.dev>
In-Reply-To: <239292.rc1241126796@nixpkgs.nixlore.dev>
References: <239292@nixpkgs.nixlore.dev> <239292.rc1241126796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239292#discussion_r1241127797
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -110,7 +110,7 @@ in buildFHSEnv rec {
>      gnome2.GConf
>      curlWithGnuTls
>      nspr
> -    nss
> +    nss_latest

yes, i was thinking the same thing,  this is a recurring issue https://github.com/NixOS/nixpkgs/pull/237123

I havent had a chance to look into it, but I think because

ldd /nix/store/d4qvavkldy88djia02866dmkrv200ir4-firefox-114.0.2/bin/.firefox-wrapped

doesnt list nss, it must be dynamically loaded elsewhere, so LD_LIBRARY_PATH takes precedence  and all FHSEnv env will have issues
