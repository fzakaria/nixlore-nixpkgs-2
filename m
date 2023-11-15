From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Wed, 15 Nov 2023 22:17:24 +0000
Message-ID: <214021.rc1394896936@nixpkgs.nixlore.dev>
In-Reply-To: <214021.rc1394796478@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev> <214021.rc1394796478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1394896936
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

Hmm that is a good point, and while an implementation like `map . filter . imap` would also stack overflow [because of `filter`](https://github.com/NixOS/nixpkgs/pull/119286#issuecomment-818443608), it wouldn't overflow as quickly. In some quick testing, the version here can already stack overflow for 100'000 elements, while a `map . filter . imap`-based implementation can handle up to 8'000'000 elements.

Furthermore, doing some benchmarking, a `map . filter . imap`-based implementation even uses less memory[^1] (though it's close), it's also much less code..

[^1]: `NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats.json nix-instantiate --eval --strict --expr 'with import ./lib; ifilter0 (i: x: i == 0 || x == 10000 - 1) (genList (i: i) 10000)'`

As neat as the current implementation is, unfortunately I don't think it makes sense to use it 😅

I'll change it, but as an honorary mention I'll leave the neat implementation in the parent commit!
