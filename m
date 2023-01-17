From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Tue, 17 Jan 2023 19:33:16 +0000
Message-ID: <209375.rc1072707673@nixpkgs.nixlore.dev>
In-Reply-To: <209375.rc1069219632@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.rc1069219632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1072707673
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
>      # An empty string is not a valid relative path, so we need to return a `.` when we have no components
>      (if components == [] then "." else concatStringsSep "/" components);
>  
> +
> +  # Takes a Nix path value and deconstructs it into the filesystem root
> +  # (generally `/`) and a subpath
> +  deconstructPath =

It's not just splitting it from the root but also splitting the path itself. Ultimately this is an internal variable name, it doesn't matter much as long as we don't expose it.
