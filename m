From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 19:20:10 +0000
Message-ID: <209375.rc1069916610@nixpkgs.nixlore.dev>
In-Reply-To: <209375.rc1069219632@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.rc1069219632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069916610
X-GitHub-Login: roberth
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

splitPath would also be a name for something like `strings.split "/"`

`splitPathFromRoot`?
