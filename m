From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Enable argon2 hash support by default
Date: Thu, 29 Apr 2021 12:57:27 +0000
Message-ID: <121082.rc623026114@nixpkgs.nixlore.dev>
In-Reply-To: <121082.rc622671191@nixpkgs.nixlore.dev>
References: <121082@nixpkgs.nixlore.dev> <121082.rc622671191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121082#discussion_r623026114
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
>    postBuild = ''
>      make $makeFlags CC=$CC -C contrib/slapd-modules/passwd/sha2
>      make $makeFlags CC=$CC -C contrib/slapd-modules/passwd/pbkdf2
> +    make $makeFlags CC=$CC -C contrib/slapd-modules/passwd/argon2

I don't understand the question. This builds the argon2 slapd module the same way it builds the sha2 and pbkdf2 ones. Cleanups of the derivation in general should be a separate PR.
