From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Thu, 19 Jan 2023 02:27:41 +0000
Message-ID: <188301.rc1080749256@nixpkgs.nixlore.dev>
In-Reply-To: <188301.rc969440931@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev> <188301.rc969440931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#discussion_r1080749256
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -229,6 +229,42 @@ let
> [...]
> +      filterFiles ./. (lib.hasSuffix ".html")
> +  */
> +  filterFiles = src: filter:
> +    let
> +      includedPaths =
> +        builtins.filter
> +          filter
> +          (lib.filesystem.listFilesRecursive src);

I just tried
```
lib.filesystem.listFilesRecursive (lib.cleanSource ./.)
```
in nixpkgs and it worked.
