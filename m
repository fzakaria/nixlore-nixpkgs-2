From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Enable argon2 hash support by default
Date: Fri, 30 Apr 2021 09:11:57 +0000
Message-ID: <121082.rc623732886@nixpkgs.nixlore.dev>
In-Reply-To: <121082.rc622671191@nixpkgs.nixlore.dev>
References: <121082@nixpkgs.nixlore.dev> <121082.rc622671191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121082#discussion_r623732886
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

I don't know. Isn't `-j$NIX_BUILD_CORES` part of `$makeFlags` already?

This PR added support for another slapd module, the same way other slapd modules were added here. The build system looks a bit arcane, and I can understand just another component was added the same way others are already in there.

If you want to do further cleanups, feel free to send a PR.
