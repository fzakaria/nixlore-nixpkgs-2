From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.async-generator: rename from async_generator
Date: Wed, 09 Aug 2023 04:22:52 +0000
Message-ID: <248081.c1670629999@nixpkgs.nixlore.dev>
In-Reply-To: <248081@nixpkgs.nixlore.dev>
References: <248081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248081#issuecomment-1670629999
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @adisbladis: Does this part in poetry2nix/default.nix need to change?
> ```
> # Remove Python packages aliases with non-normalized names to avoid issues with infinite recursion (issue #750).
> (self: super: {
>   # Upstream nixpkgs uses non canonical names
>   async-generator = super.async-generator or super.async_generator or null;
> })
> ```


I don't think it has to as we're using super and not self.
This shouldn't be a source of infinite recursion.
