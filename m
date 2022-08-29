From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Mon, 29 Aug 2022 09:30:35 +0000
Message-ID: <188354.rc957091322@nixpkgs.nixlore.dev>
In-Reply-To: <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r957091322
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,44 @@
> [...]
>  
> +  # findSuffix: String -> Path -> [ Path ]
> +  #
> +  # Given a suffix and directory, return a filtered list containing the full
> +  # path to all files matching the given suffix recursively.
> +  #
> +  # Example:
> +  #   findSuffix ".h" "${glibc.dev}/include/protocols"

This is a bad examples because it encourages IFD.
IFD isn't bad when it's the only option, but I've seen a couple of cases where people use it for things that are easily achieved without IFD in the depending derivation.

Could you change this to a fictional local source, like `findSuffix ".h" ./src`?
