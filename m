From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Enable argon2 hash support by default
Date: Thu, 29 Apr 2021 01:12:13 +0000
Message-ID: <121082.rc622670675@nixpkgs.nixlore.dev>
In-Reply-To: <121082.patch.3466530d666b@nixpkgs.nixlore.dev>
References: <121082@nixpkgs.nixlore.dev> <121082.patch.3466530d666b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121082#discussion_r622670675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -76,6 +80,7 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      make $installFlags install -C contrib/slapd-modules/passwd/sha2
>      make $installFlags install -C contrib/slapd-modules/passwd/pbkdf2
> +    make $installFlags install-lib -C contrib/slapd-modules/passwd/argon2
>      chmod +x "$out"/lib/*.{so,dylib}

Question: Why do those lib need the x bit set? Maybe we should add a comment to clarify this.

Seems to by introduced by https://github.com/NixOS/nixpkgs/pull/19288. @Mic92 do you remember why this was required?
