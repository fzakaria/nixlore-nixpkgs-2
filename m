From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_78: 78.4.0 -> 78.8.0
Date: Tue, 23 Feb 2021 08:49:27 +0000
Message-ID: <114030.rc580857727@nixpkgs.nixlore.dev>
In-Reply-To: <114030.patch.0dcd780908e5@nixpkgs.nixlore.dev>
References: <114030@nixpkgs.nixlore.dev> <114030.patch.0dcd780908e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114030#discussion_r580857727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/78.nix b/pkgs/development/interpreters/spidermonkey/78.nix
> @@ -96,6 +95,15 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelBuilding = true;
>  
> +  postPatch = ''
> +    # This patch is a manually applied fix of
> +    #   https://bugzilla.mozilla.org/show_bug.cgi?id=1644600
> +    # Once that bug is fixed, this can be removed.
> +    # This is needed in, for example, `zeroad`.
> +    sed -i "s/class SharedArrayRawBufferRefs {/class JS_PUBLIC_API SharedArrayRawBufferRefs {/g" \

Can we use here substituteInPlace to make this simpler?
