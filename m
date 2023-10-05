From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 19:50:54 +0000
Message-ID: <259039.rc1347900746@nixpkgs.nixlore.dev>
In-Reply-To: <259039.patch.09325d24b685@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev> <259039.patch.09325d24b685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#discussion_r1347900746
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
> @@ -16,6 +16,7 @@ stdenv.mkDerivation {
>    dontStrip = debug;
>    installPhase = ''
>      mkdir -p $out/bin
> -    $CC $CFLAGS ${./wrapper.c} -o $out/bin/security-wrapper
> +    cp ${glibcSrc}/sysdeps/generic/unsecvars.h .

Nit: I wonder if this might be better moved to a separate derivation so it can be cached on its own, vs. requiring fetching glibcSrc to build wrappers.

I don't think this needs to block this change though, but might be worth a try if someone is looking for future improvements.
