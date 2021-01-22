From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Fri, 22 Jan 2021 03:35:39 +0000
Message-ID: <107214.rc562367156@nixpkgs.nixlore.dev>
In-Reply-To: <107214.rc562366745@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.rc562366745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r562367156
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -24,8 +24,6 @@ rec {
>        # Either of these can be losslessly-extracted from `parsed` iff parsing succeeds.
>        system = parse.doubleFromSystem final.parsed;
>        config = parse.tripleFromSystem final.parsed;
> -      # Just a guess, based on `system`
> -      platform = platforms.select final;

I guess this wouldn't work with the renames though... Maybe it's not worth it.
