From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib,doc: remove obvious usages of toString on paths
Date: Wed, 09 Nov 2022 13:35:18 +0000
Message-ID: <199772.rc1017945959@nixpkgs.nixlore.dev>
In-Reply-To: <199772.patch.66cf79f28218@nixpkgs.nixlore.dev>
References: <199772@nixpkgs.nixlore.dev> <199772.patch.66cf79f28218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199772#discussion_r1017945959
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -140,7 +140,7 @@ let
>        origSrc = if isFiltered then src.origSrc else src;
>      in lib.cleanSourceWith {
>        filter = (path: type:
> -        let relPath = lib.removePrefix (toString origSrc + "/") (toString path);
> +        let relPath = lib.removePrefix (origSrc + "/") (path);

??

`removePrefix` doesn't work on paths, does it? Won't this copy every single `path` to the store?

EDIT: ah, this was reverted
