From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Tue, 14 Nov 2023 08:50:00 +0000
Message-ID: <214021.rc1392208626@nixpkgs.nixlore.dev>
In-Reply-To: <214021.rc1096179195@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev> <214021.rc1096179195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1392208626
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

Turns out it [already exists](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.lists.count)! Now using it instead :)
