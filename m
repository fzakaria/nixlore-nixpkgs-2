From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 06 Nov 2022 23:15:04 +0000
Message-ID: <198470.rc1014910691@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1014907498@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1014907498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1014910691
X-GitHub-Login: RaitoBezarius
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

That's a lot better than my version :) thank you!
