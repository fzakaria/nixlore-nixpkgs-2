From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sat, 23 Jan 2021 21:26:39 +0000
Message-ID: <102225.rc563201345@nixpkgs.nixlore.dev>
In-Reply-To: <102225.rc563200493@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev> <102225.rc563200493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#discussion_r563201345
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsrht/default.nix b/pkgs/build-support/fetchsrht/default.nix
> @@ -0,0 +1,29 @@
> +{ fetchzip, lib }:
> +
> +{ user ? null
> +, group ? null

I generally think the `user`, `group` thing is an unnecessary complications and handling conditional args is always a nightmare to maintain because the expressions get obfuscated. With the `group` prefix potentially not being stable this sounds even worse.

Also the quality of life improvement of `user = "foo"` over `owner = "~foo"` isn't really worth it imo.
