From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Mon, 24 Apr 2023 18:11:08 +0000
Message-ID: <222981.rc1175630682@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1174595962@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1174595962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1175630682
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,580 @@
> [...]
> +  #   # - It improves laziness
> +  #   # - It allows keeping the attribute set as a `builtins.readDir` cache
> +  #   | null
> +  #
> +  # # A directory
> +  # <directory> =
> +  #   # The inclusion state for every directory entry
> +  #   { <name> = <entry>; }

The idea is to not require users to create the file set structure manually, providing functions for creating them instead. Similarly to not require users to inspect file sets manually, providing functions for that instead.

I've now changed the attributes of file sets to be prefixed with a `_` to indicate the fact that they're internal, which I think should be good enough for this.
