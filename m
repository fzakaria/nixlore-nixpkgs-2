From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:52:47 +0000
Message-ID: <101139.rc510066402@nixpkgs.nixlore.dev>
In-Reply-To: <101139.patch.c9f8f66248dd@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.patch.c9f8f66248dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510066402
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -110,7 +114,7 @@ rec {
>      # Return early if we only have one element
>      # This also makes it work for functions, because the foldl' below would try
>      # to compare the first element with itself, which is false for functions
> -    else if length defs == 1 then (elemAt defs 0).value
> +    else if length defs == 1 then (head defs).value

This should go into its own commit.
