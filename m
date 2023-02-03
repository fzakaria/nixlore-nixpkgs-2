From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Fri, 03 Feb 2023 19:19:41 +0000
Message-ID: <214021.rc1096186535@nixpkgs.nixlore.dev>
In-Reply-To: <214021.rc1096179195@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev> <214021.rc1096179195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1096186535
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -116,6 +116,57 @@ rec {
> [...]
> +      includeList = imap0 ipred input;
> +
> +      # The length of output, calculated by iterating over includeList and counting the true's
> +      outputLength = foldl' (count: include:
> +        if include
> +        then count + 1
> +        else count
> +      ) 0 includeList;

What function are you thinking of here? Because this code here counts the number of `true` elements, I don't think that has a lot of applications
