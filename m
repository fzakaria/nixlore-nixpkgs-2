From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] `types.path`: Do not allow lists of strings
Date: Fri, 30 Dec 2022 21:53:27 +0000
Message-ID: <208168.rc1059528964@nixpkgs.nixlore.dev>
In-Reply-To: <208168.patch.d103811173b7@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev> <208168.patch.d103811173b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168#discussion_r1059528964
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -798,10 +798,33 @@ rec {
> [...]
> +
> +  /* Check whether a list or other value can be coerced to a string leniently.
> +
> +     Many types of value are coercible to string this way, including int, float,
> +     null, bool, list of similarly coercible.
> +
> +     This follows Nix's internal coerceToString(coerceMore = true) logic,
> +     except for external types, for which we return false.

We probably don't need to mention external types.
