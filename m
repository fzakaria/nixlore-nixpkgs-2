From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Tue, 11 Jan 2022 03:41:38 +0000
Message-ID: <152518.rc781736426@nixpkgs.nixlore.dev>
In-Reply-To: <152518.rc781144701@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.rc781144701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r781736426
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +  */
> +  postFixup = ''
> +    wrapProgram $out/bin/gnc-fq-check \
> +      --prefix PERL5LIB : "${with perlPackages; makeFullPerlPath [ DateManip FinanceQuote ]}"
> +    wrapProgram $out/bin/gnc-fq-dump  \
> +      --prefix PERL5LIB : "${with perlPackages; makeFullPerlPath [ DateManip FinanceQuote ]}"
> +    wrapProgram $out/bin/gnc-fq-helper \
> +      --prefix PERL5LIB : "${with perlPackages; makeFullPerlPath [ DateManip FinanceQuote ]}"

fixed in 072900f31f1598aca35feb66e4c553bbe69a9509
