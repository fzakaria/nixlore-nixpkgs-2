From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 06 Nov 2022 22:54:00 +0000
Message-ID: <198470.rc1014907498@nixpkgs.nixlore.dev>
In-Reply-To: <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1014907498
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -640,6 +674,16 @@ in {
>          ++ (optional (versionOlder cfg.package.version "23") (upgradeWarning 22 "22.05"))
>          ++ (optional (versionOlder cfg.package.version "24") (upgradeWarning 23 "22.05"))
>          ++ (optional (versionOlder cfg.package.version "25") (upgradeWarning 24 "22.11"))
> +        ++ (optional cfg.enableBrokenCiphersForSSE ''
> +          You enabled OpenSSL 1.x for NextCloud, this is not necessary except if you
> +          are running a RC4-based server side encryption, we advise you to disable server-side

Hmm... with respect to the discussion below I'm not sure if that's a bit too harsh. How about something like "You're using PHP's openssl extension built against OpenSSL 1.1. This is only necessary if you're using server-side encryption. Please keep in mind that it's using the broken RC4 cipher"?
