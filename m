From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Mon, 07 Nov 2022 10:02:30 +0000
Message-ID: <198470.rc1015224266@nixpkgs.nixlore.dev>
In-Reply-To: <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1015224266
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -80,6 +85,35 @@ in {
> [...]
> +        a specific legacy profile to re-enable it.
> +
> +        If you upgrade to a NextCloud using OpenSSL ≥ 3 and have
> +        server-side encryption configured, you will not be able to access
> +        your files anymore, enabling this option can restore access to your files.
> +
> +        It is advised to [disable server-side encryption](https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/encryption_configuration.html#disabling-encryption) as it is unclear
> +        it provides any amount of security beyond encryption for S3-style buckets

I'd probably say "external storage" rather than S3 as the reasoning applies to any kind of storage you're not operating on your own. Also, I'd probably alter the wording a bit here: "Unless you're using external storage, it's advised to [disable server-side encryption](...)`.
