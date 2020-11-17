From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ec2-metadata-fetcher: use IMDSv2, fetch public-ipv4 as well
Date: Tue, 17 Nov 2020 03:36:57 +0000
Message-ID: <96593.rc524863670@nixpkgs.nixlore.dev>
In-Reply-To: <96593.patch.c733138132f9@nixpkgs.nixlore.dev>
References: <96593@nixpkgs.nixlore.dev> <96593.patch.c733138132f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96593#discussion_r524863670
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
> @@ -1,23 +1,37 @@
> [...]
> +      wget ${wgetExtraOptions} "$@";
> +    }
> +  '';
> +in
>  ''
> +  imds=http://169.254.169.254/2009-04-04
>    metaDir=${targetRoot}etc/ec2-metadata
>    mkdir -m 0755 -p "$metaDir"

Should I be doing a `rm -f $metaDir/*` here? Otherwise, files that might exist in certain conditions only (e.g. `/etc/ec2-metadata/public-ipv4`) might persist when they should be removed (if the public ipv4 goes away for some reason).
