From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php < 7.4: Fix validation of PKG_CONFIG var
Date: Sun, 14 Jun 2020 19:07:38 +0000
Message-ID: <90249.rc439858867@nixpkgs.nixlore.dev>
In-Reply-To: <90249.rc439811043@nixpkgs.nixlore.dev>
References: <90249@nixpkgs.nixlore.dev> <90249.rc439811043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90249#discussion_r439858867
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -195,9 +195,10 @@ let
>  
>            hardeningDisable = [ "bindnow" ];
>  
> -          preConfigure = ''
> -            # Don't record the configure flags since this causes unnecessary
> -            # runtime dependencies
> +          preConfigure =

True, as this is a rush fix.

I should put in some docs somewhere that comments outside of string literals is preferred for sake of rebuilds, so as I am not tempted to do this on a case-by-case basis so much :).
