From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: more no-op exp cleanup
Date: Thu, 18 Jun 2020 00:07:40 +0000
Message-ID: <90368.rc441898487@nixpkgs.nixlore.dev>
In-Reply-To: <90368.rc441517389@nixpkgs.nixlore.dev>
References: <90368@nixpkgs.nixlore.dev> <90368.rc441517389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90368#discussion_r441898487
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -112,16 +112,10 @@ buildPythonApplication rec {
> [...]
> -  '';
> +  # Anki does not use setup.py
> +  dontBuild = true;
>  
>    postPatch = ''
> -    # Remove unused starter. We'll create our own, minimalistic,
> -    # starter.
> -    # rm anki/anki

It was commented out back in 2018 and we seem to have been fine without it, so I'd say so:
https://github.com/NixOS/nixpkgs/commit/a30e30432da95d6eae8713b57ca5708d892a3263
