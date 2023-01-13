From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Fri, 13 Jan 2023 10:08:15 +0000
Message-ID: <209099.rc1069179152@nixpkgs.nixlore.dev>
In-Reply-To: <209099@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1069179152
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/generate.awk b/lib/path/tests/generate.awk
> @@ -28,10 +29,13 @@ BEGIN {
>  
>    # add extra weight for null, indicating the end of the string
>    # Must be at least 1 to have strings end at all
> -  total = upperslash + 1 + extranullweight
> +  uppernewstring = upperslash + 1 + extranullweight
> +
> +  total = uppernewstring + 1 + extraelemweight

I'm really not fond of this extra complexity, see the comment at the end of the Nix file.
