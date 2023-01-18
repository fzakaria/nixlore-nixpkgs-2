From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Wed, 18 Jan 2023 16:17:19 +0000
Message-ID: <210812.rc1073754652@nixpkgs.nixlore.dev>
In-Reply-To: <210812.patch.eccc1e5bf482@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev> <210812.patch.eccc1e5bf482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#discussion_r1073754652
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -458,7 +458,14 @@ sub addEntry {
> [...]
> +        if (system("$path/append-initrd-secrets", $initrdSecretsPathTemp) != 0) {
> +          if ($current) {
> +              die "failed to create initrd secrets $!\n";
> +          } else {
> +              say STDERR "warning: failed to create initrd secrets for \"$name\", an older generation";
> +              say STDERR "note: this is normal after having removed or renamed a file in `boot.initrd.secrets`";
> +          }
> +        }

You may also be interested in this fix, please take a look:
https://github.com/NixOS/nixpkgs/pull/209156
