From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.subpath.components`: init
Date: Fri, 21 Jul 2023 10:04:50 +0000
Message-ID: <242695.rc1270500082@nixpkgs.nixlore.dev>
In-Reply-To: <242695.patch.4e14f5fee6a6@nixpkgs.nixlore.dev>
References: <242695@nixpkgs.nixlore.dev> <242695.patch.4e14f5fee6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242695#discussion_r1270500082
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -336,6 +336,37 @@ in /* No rec! Add dependencies on this file at the top. */ {
>                ${subpathInvalidReason path}''
>        ) 0 subpaths;
>  
> +  /*
> +  Split [a subpath](#function-library-lib.path.subpath.isValid) into its path component strings.
> +  Throw an error if the subpath isn't valid.
> +  Note that the returned path components are also valid subpath strings, though they are not [normalised](#function-library-lib.path.subpath.normalise).

```suggestion
  Note that the returned path components are also valid subpath strings, though they are intentionally not [normalised](#function-library-lib.path.subpath.normalise).
```

Reinforces that path component strings aren't supposed to be normalized, having `./`. In case someone thinks this function can be improved.
