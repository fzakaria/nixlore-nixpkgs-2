From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: avoid testing DES-encrypted passwords
Date: Tue, 21 Mar 2023 16:42:40 +0000
Message-ID: <222022.rc1143701518@nixpkgs.nixlore.dev>
In-Reply-To: <222022.patch.9666d43d40b7@nixpkgs.nixlore.dev>
References: <222022@nixpkgs.nixlore.dev> <222022.patch.9666d43d40b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222022#discussion_r1143701518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
>      sed -i -s -E 's!\bcat\b!${coreutils}/bin/cat!g' src/lib-smtp/test-bin/*.sh
>  
>      patchShebangs src/config/settings-get.pl
> +
> +    # DES-encrypted passwords are not supported by NixPkgs anymore

nit *Nixpkgs
