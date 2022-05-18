From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Wed, 18 May 2022 11:43:57 +0000
Message-ID: <173439.rc875793096@nixpkgs.nixlore.dev>
In-Reply-To: <173439.patch.1d24e9ae37c3@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev> <173439.patch.1d24e9ae37c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#discussion_r875793096
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -1,90 +1,110 @@
> [...]
> -  '' + lib.optionalString withCyrusSasl ''
> -      substituteInPlace "$f" --replace '-lsasl2' '-L${cyrus_sasl.out}/lib -lsasl2'
> -  '' + ''
> -    done
>    '';
>  
> +  installFlags = [
> +    "prefix=${placeholder "out"}"

I thought `makeFlags` gets merged into `installFlags`? If so, this and `moduledir` are redundant. If not, I thought wrong.
