From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Tue, 17 Jan 2023 19:24:01 +0000
Message-ID: <210423.rc1072698694@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1069325448@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1069325448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1072698694
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
> [...]
> +    isDescendantOf /foo /foo
> +    => true
> +    isDescendantOf /foo/bar /foo
> +    => false
> +    isDescendantOf /. /foo
> +    => true
> +  */
> +  isDescendantOf = ancestor: descendant:

I do like how the names make the ordering clear. I'll change this to `ancestor` and `potentialDescendant` though
