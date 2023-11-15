From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Wed, 15 Nov 2023 22:23:27 +0000
Message-ID: <214021.rc1394902781@nixpkgs.nixlore.dev>
In-Reply-To: <214021.rc1394796478@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev> <214021.rc1394796478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1394902781
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -164,6 +164,53 @@ rec {
> [...]
> +      # The length of output
> +      outputLength = count id includeList;
> +
> +      # Return the next included input index that's equal to or larger to the
> +      # given starting index
> +      nextIncludedInputIndex = i:
> +        if elemAt includeList i then i
> +        else nextIncludedInputIndex (i + 1);

I also added a warning to mention that stack overflow can happen: [(diff)](https://github.com/NixOS/nixpkgs/compare/f97d50d0ebef8da07c2389a150fe1cb711685622..fbc84206a27d7c7dc0c69bd3a9b449da07d0a716)
