From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Enable argon2 hash support by default
Date: Thu, 29 Apr 2021 12:55:15 +0000
Message-ID: <121082.rc623024342@nixpkgs.nixlore.dev>
In-Reply-To: <121082.rc622670675@nixpkgs.nixlore.dev>
References: <121082@nixpkgs.nixlore.dev> <121082.rc622670675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121082#discussion_r623024342
X-GitHub-Login: flokli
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

Please look at the commit message in the PR - it states the reason. It's a bit too long to also have as a comment iMHO
