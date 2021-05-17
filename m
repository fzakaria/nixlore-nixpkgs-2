From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybox: 2020-05-01 -> 2021-04-07
Date: Mon, 17 May 2021 15:56:34 +0000
Message-ID: <123013.rc633657820@nixpkgs.nixlore.dev>
In-Reply-To: <123013.rc633192578@nixpkgs.nixlore.dev>
References: <123013@nixpkgs.nixlore.dev> <123013.rc633192578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123013#discussion_r633657820
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/waybox/default.nix b/pkgs/applications/window-managers/waybox/default.nix
> @@ -16,13 +16,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "wizbright";
>      repo = pname;
> -    rev = "93811898f0eea3035145f593938d49d5af759b46";
> -    sha256 = "IOdKOqAQD87Rs3td8NVEgMnRF6kQSuQ64UVqeVqMBSM=";
> +    rev = "309ccd2faf08079e698104b19eff32b3a255b947";
> +    sha256 = "0kzss266jf1kgwnhk42vaakbmn269nphlq9xjsapp6mhccd9qz8v";

Uniformization.
I am using the `nix` tool for building and testing the packages, and they output the hashes in SRI format. I am not using nix-prefetch-url at all, I just update the source and use `sha256="";` (an empty string). It returns me the expected hash, always in SRI format.

Because of it, I am using SRI hashes. Indeed, there are some corners to be trimmed (e.g. `hash` argument fails for `fetchsvn`), but at least the `sha256=<SRI hash format>;` always worked as expected.
