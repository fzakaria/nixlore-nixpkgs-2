From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.LaTeXML: use host perl and reenable tests except for epub
Date: Thu, 03 Sep 2020 17:20:58 +0000
Message-ID: <95812.rc483137848@nixpkgs.nixlore.dev>
In-Reply-To: <95812.rc480932779@nixpkgs.nixlore.dev>
References: <95812@nixpkgs.nixlore.dev> <95812.rc480932779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95812#discussion_r483137848
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10400,6 +10400,9 @@ let
>      };
>      propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent TextUnidecode URI XMLLibXML XMLLibXSLT shortenPerlShebang ];
>      doCheck = false;  # epub test fails
> +    postPatch = ''
> +      patchShebangs --host bin

Apparently not, it does work as intended without `--host` (I copied the line from another package without paying too much attention).
