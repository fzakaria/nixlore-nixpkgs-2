From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Wed, 12 Jan 2022 10:18:37 +0000
Message-ID: <152518.rc782921018@nixpkgs.nixlore.dev>
In-Reply-To: <152518.rc781142959@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.rc781142959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r782921018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +      export LD_LIBRARY_PATH="$PWD/lib:$PWD/lib/gnucash:$PWD/lib/gnucash/test:$PWD/lib/gnucash/test/future"
>    '';
> -  doCheck = true;
>  
> -  meta = {
> -    description = "Personal and small-business financial-accounting application";
> +  postInstall = ''
> +    rm $out/bin/gnc-fq-update     # remove GnuCash update utility

I think we can maybe just remove the two occurrences in https://github.com/Gnucash/gnucash/blob/4.9/libgnucash/quotes/CMakeLists.txt
