From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 06 Nov 2022 17:52:03 +0000
Message-ID: <198470.rc1014868532@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1014868430@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1014868430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1014868532
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -640,6 +674,16 @@ in {
> [...]
> +          You enabled OpenSSL 1.x for NextCloud, this is not necessary except if you
> +          are running a RC4-based server side encryption, we advise you to disable server-side
> +          encryption and disable this option to run using OpenSSL 3.x.
> +
> +          See <https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/encryption_configuration.html#disabling-encryption>
> +          on how to disable server-side encryption.
> +
> +          If you think this warning is unwarranted, please open an issue in nixpkgs.

IMHO, I see this pattern for warning that can become pestering & annoying and I do not want to give the impression we explored the whole problem space if we made a mistake and anger people, so I think it's cheap to ask for people to come explain for their use case, but that's my 2 cents. (at least, this is what I would wish for.)
