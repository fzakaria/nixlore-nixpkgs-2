From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Add documentationTarball to lib
Date: Sat, 07 Nov 2020 13:01:35 +0000
Message-ID: <103066.c723443623@nixpkgs.nixlore.dev>
In-Reply-To: <103066@nixpkgs.nixlore.dev>
References: <103066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103066#issuecomment-723443623
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, fixed

On Sat, Nov 7, 2020 at 8:55 PM Dennis Gosnell <notifications@github.com>
wrote:

> *@cdepillabout* commented on this pull request.
> ------------------------------
>
> In pkgs/test/haskell-documentationTarball/default.nix
> <https://github.com/NixOS/nixpkgs/pull/103066#discussion_r519174809>:
>
> > @@ -0,0 +1,18 @@
>
> +{ pkgs, haskellPackages }:
>
> +
>
> +let
>
> +  drv = haskellPackages.vector;
>
> +  docs = pkgs.haskell.lib.documentationTarball drv;
>
> +
>
> +in pkgs.runCommand "test haskell.lib.documentationTarball" { } ''
>
> +  tar xvzf "${docs}/${drv.name}-docs.tar.gz"
>
> +  files=$(find . -type f)
>
>
> It looks like this isn't being used anywhere?
> ⬇️ Suggested change
>
> -  files=$(find . -type f)
>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/103066#pullrequestreview-525651175>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXHWR6A35QOGTGWGFX3SOU7SPANCNFSM4TNRUGIA>
> .
>
