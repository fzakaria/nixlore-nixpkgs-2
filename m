From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Mon, 22 Apr 2024 16:38:30 +0000
Message-ID: <214021.rc1575058192@nixpkgs.nixlore.dev>
In-Reply-To: <214021.rc1394796478@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev> <214021.rc1394796478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1575058192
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

Thanks for the input, nice ideas! I'd say let's keep it at the existing `ifilter0` for now and only come back to this if/when we need more functionality :)
