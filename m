From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 14:08:08 +0000
Message-ID: <226218.rc1167551501@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167433115@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167433115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167551501
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,82 @@
> [...]
> +# when we set `configureFlags`.
> +, extraEnableFlags ? {
> +  /* The format is as follows:
> +  dnd = true;
> +  iiimf = false;
> +  scim = false;
> +  */
> +}

> Neat feature but many flags probably need extra deps aswell

I haven't thoroughly checked, but I kind of got the impression that most if not all of them don't.

> I like this pattern though as, contrary to list args

Me too, and one of the best implementations I had for this kind of Nix build configuration is in Gnuradio:

https://github.com/NixOS/nixpkgs/blob/2ba48cc8dee2249526efeda1d2c629a2ec625229/pkgs/applications/radio/gnuradio/default.nix#L42-L85

However, here it'll become a little more complicated, as the naming of the options in `./configure` are not consistent as in Gnuradio... If you are up to these idea, I'll find time to go ahead and implement it.
