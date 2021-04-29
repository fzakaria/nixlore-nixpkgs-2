From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Enable argon2 hash support by default
Date: Thu, 29 Apr 2021 01:14:01 +0000
Message-ID: <121082.rc622671191@nixpkgs.nixlore.dev>
In-Reply-To: <121082.patch.3466530d666b@nixpkgs.nixlore.dev>
References: <121082@nixpkgs.nixlore.dev> <121082.patch.3466530d666b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121082#discussion_r622671191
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

Does this build something multithreaded? Does it required -j$NIX_BUILD_CORES.
