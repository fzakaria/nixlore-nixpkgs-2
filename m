From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Wed, 18 May 2022 11:40:43 +0000
Message-ID: <173439.rc875790416@nixpkgs.nixlore.dev>
In-Reply-To: <173439.patch.1d24e9ae37c3@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev> <173439.patch.1d24e9ae37c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#discussion_r875790416
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -1,90 +1,110 @@
> [...]
> -  ] ++ lib.optional (!withCyrusSasl) "--without-cyrus-sasl"
> -    ++ lib.optional stdenv.isFreeBSD "--with-pic";
> +  ] ++ lib.optional stdenv.isFreeBSD "--with-pic";
> +
> +  makeFlags= [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +    "STRIP="  # Disable install stripping as it breaks cross-compiling. We strip binaries anyway in fixupPhase.
> +    "prefix=${placeholder "out"}"

can we omit the configureflag if we pass this here?
