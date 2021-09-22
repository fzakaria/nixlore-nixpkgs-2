From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimpager: supply runtimeShell to Makefile
Date: Wed, 22 Sep 2021 20:37:44 +0000
Message-ID: <138985.rc714292353@nixpkgs.nixlore.dev>
In-Reply-To: <138985.rc714258250@nixpkgs.nixlore.dev>
References: <138985@nixpkgs.nixlore.dev> <138985.rc714258250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138985#discussion_r714292353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vimpager/build.nix b/pkgs/tools/misc/vimpager/build.nix
> @@ -18,6 +19,10 @@ stdenv.mkDerivation {
>      rev    = version;
>    };
>  
> +  postPatch = lib.optionalString (version != "2.06") ''

> An alternative might be to add the patch in an .overrideAttrs in latest.nix instead?

That sounds like a cleaner solution which I think we should choose here.
