From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: use nss matching firefox so that firefox works inside FHSEnv
Date: Sun, 25 Jun 2023 10:36:33 +0000
Message-ID: <239292.rc1241126796@nixpkgs.nixlore.dev>
In-Reply-To: <239292.patch.87c45fb1e1e6@nixpkgs.nixlore.dev>
References: <239292@nixpkgs.nixlore.dev> <239292.patch.87c45fb1e1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239292#discussion_r1241126796
X-GitHub-Login: mweinelt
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

`firefox` uses `nss_latest`, while `firefox-esr` uses `nss`, and ideally it would work with both, so why doesn't it? I don't think this can be the correct solution.
