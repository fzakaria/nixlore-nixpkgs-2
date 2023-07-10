From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.subpath.components`: init
Date: Mon, 10 Jul 2023 21:11:18 +0000
Message-ID: <242695.rc1258919748@nixpkgs.nixlore.dev>
In-Reply-To: <242695.rc1258778065@nixpkgs.nixlore.dev>
References: <242695@nixpkgs.nixlore.dev> <242695.rc1258778065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242695#discussion_r1258919748
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -336,6 +336,34 @@ in /* No rec! Add dependencies on this file at the top. */ {
>                ${subpathInvalidReason path}''
>        ) 0 subpaths;
>  
> +  /* Split a subpath into its path component strings.
> +  Throw an error if the subpath isn't valid, see `lib.path.subpath.isValid`.
> +  Note that the returned path component strings are not valid subpaths themselves.

I don't even think it's unfortunate. Those are clearly components, not subpaths. No ambiguity there, no inconsistency.
