From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Wed, 18 May 2022 12:30:35 +0000
Message-ID: <173439.rc875833921@nixpkgs.nixlore.dev>
In-Reply-To: <173439.rc875793096@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev> <173439.rc875793096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#discussion_r875833921
X-GitHub-Login: mweinelt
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

Nope, that does not seem to be the case.
