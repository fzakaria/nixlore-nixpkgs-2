From: "DanNixon" <DanNixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.CryptHSXKPasswd: init at 3.6
Date: Sat, 21 Oct 2023 13:14:14 +0000
Message-ID: <237446.rc1367728675@nixpkgs.nixlore.dev>
In-Reply-To: <237446.rc1367689297@nixpkgs.nixlore.dev>
References: <237446@nixpkgs.nixlore.dev> <237446.rc1367689297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237446#discussion_r1367728675
X-GitHub-Login: DanNixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -4846,6 +4846,26 @@ with self; {
> [...]
> +  CryptHSXKPasswd = buildPerlPackage {
> +    pname = "Crypt-HSXKPasswd";
> +    version = "3.6";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/B/BA/BARTB/Crypt-HSXKPasswd-v3.6.tar.gz";
> +      hash = "sha256-lZ3MX58BG/ALha0i31ZrerK/XqHTYrDeD7WuKfvEWLM=";
> +    };
> +    buildInputs = [ Clone DateTime FileHomeDir FileShare FileShareDir GetoptLong JSON ListMoreUtils MathRound Readonly TextUnidecode TypeTiny ];

Thanks for noticing and fixing this, this has been the first time I've came across `propagatedBuildInputs` (although looking at some of the other Perl packages I am not sure how I missed it the first time round).
