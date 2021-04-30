From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Enable argon2 hash support by default
Date: Fri, 30 Apr 2021 00:04:33 +0000
Message-ID: <121082.rc623502175@nixpkgs.nixlore.dev>
In-Reply-To: <121082.rc622671191@nixpkgs.nixlore.dev>
References: <121082@nixpkgs.nixlore.dev> <121082.rc622671191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121082#discussion_r623502175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
>    postBuild = ''
>      make $makeFlags CC=$CC -C contrib/slapd-modules/passwd/sha2
>      make $makeFlags CC=$CC -C contrib/slapd-modules/passwd/pbkdf2
> +    make $makeFlags CC=$CC -C contrib/slapd-modules/passwd/argon2

> This builds the argon2 slapd module the same way it builds the sha2 and pbkdf2 ones.

So they are also missing this?

> Cleanups of the derivation in general should be a separate PR.

Its not like this is a pressing issue and we didn't have time for that. nixpkgs is so big that while we are rebuilding something and looking into a package we should also cleanup obvious things.
