From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Sun, 23 Apr 2023 14:57:32 +0000
Message-ID: <222981.rc1174595962@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1174595962
X-GitHub-Login: roberth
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

When this constructor is passed a single item, it does not add a file to the fileset, so it allows multiple representations of the same set of files.
Some ideas; either
 - _always_ use a smart constructor to prevent this from happening (including operations such as intersection), or
 - change the definition of this data structure to be more than a set, or
 - make sure that the difference is never observable, burdening all the functions that read from this, assuming users don't read the structure themselves

In the latter case, you'd want to return an object with methods only, at least to users, which is a bit inefficient, but perhaps quite nice to use. It also adds a bunch more code, so I don't know whether it'd be a good idea to implement that at this point.
