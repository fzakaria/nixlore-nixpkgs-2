From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 18 Jun 2023 23:04:14 +0000
Message-ID: <225503.rc1233401142@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.5ecc48b8fffc@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.5ecc48b8fffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1233401142
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -458,6 +458,7 @@ texlinks = stdenv.mkDerivation rec {
>    '';
>  };
>  
> +inherit asymptote;

As far as I can tell, building `asymptote` does not really require texlive -- it's just used to generate its documentation. As the documentation is also available in the texlive-doc-package and using texdoc is far more convenient than manually browsing to the pdf in the `asymptote`-package anyway, just not generating the documentation in the `asymptote` derivation would be by far the best option to break up this inconvenient dependency chain.

Unfortunately, asymptote's build system is terrible and “not generating the documentation” does not appear to be a usecase they support, so disabling that is slightly painful.

I'd rather leave asympote in, the rebuilds only annoy people working on texlive (i.e. you). But as nobody has ever complained about `asymptote` not being in texlive in nixpkgs, removing it again is also fine.

btw: xasy is also broken.
