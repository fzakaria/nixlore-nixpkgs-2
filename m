From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.CompressRawLzma: init at 2.101
Date: Sun, 31 Oct 2021 15:25:55 +0000
Message-ID: <142679.rc739838459@nixpkgs.nixlore.dev>
In-Reply-To: <142679.patch.fc5d73448124@nixpkgs.nixlore.dev>
References: <142679@nixpkgs.nixlore.dev> <142679.patch.fc5d73448124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142679#discussion_r739838459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3518,6 +3518,27 @@ let
> [...]
> +  CompressRawLzma = buildPerlPackage {
> +    pname = "Compress-Raw-Lzma";
> +    version = "2.101";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/P/PM/PMQS/Compress-Raw-Lzma-2.101.tar.gz";
> +      sha256 = "bb267fd31981eda11f444038f8a0fca4b94a51ae61b2db71246abf6a4d322a36";
> +    };
> +    buildInputs = [ pkgs.xz ];

If some shared object is linked against xz we don't need explicitly that line.
