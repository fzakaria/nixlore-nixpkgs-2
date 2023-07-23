From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: fix gapps wrapper
Date: Sun, 23 Jul 2023 17:35:24 +0000
Message-ID: <242513.rc1271485612@nixpkgs.nixlore.dev>
In-Reply-To: <242513.rc1271473142@nixpkgs.nixlore.dev>
References: <242513@nixpkgs.nixlore.dev> <242513.rc1271473142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242513#discussion_r1271485612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -146,6 +146,7 @@ stdenv.mkDerivation rec {
>      DEFAULT_JVM_OPTS=$(sed -n -E "s/^DEFAULT_JVM_OPTS='(.*)'$/\1/p" $out/bin/JabRef | sed -e "s|\$APP_HOME|$out|g" -e 's/"//g')
>      rm $out/bin/*
>  
> +    runHook gappsWrapperArgsHook

Can we just move the wrapping to postFixup? This would way easier than changing the wrapper itself.
