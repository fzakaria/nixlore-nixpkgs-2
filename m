From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Fri, 14 Jan 2022 04:35:29 +0000
Message-ID: <152518.rc784501466@nixpkgs.nixlore.dev>
In-Reply-To: <152518.rc781142959@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.rc781142959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r784501466
X-GitHub-Login: StephenWithPH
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

Thank you for the pointer. Fixed in dccda595ca631314b988a300e5a8058d444c8e38 .

I did the same for valgrind.
