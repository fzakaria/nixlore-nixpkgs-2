From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanovna-saver: 0.5.3 -> 0.5.4
Date: Fri, 27 Jan 2023 17:16:21 +0000
Message-ID: <212628.rc1089220776@nixpkgs.nixlore.dev>
In-Reply-To: <212628.rc1087388969@nixpkgs.nixlore.dev>
References: <212628@nixpkgs.nixlore.dev> <212628.rc1087388969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212628#discussion_r1089220776
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
> @@ -2,19 +2,28 @@
> [...]
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-wKKjMcOx7NS2VAIk3OTAj7KWE1+CeAzctdgdidT+HMA=";
> +    sha256 = "sha256-CLfgDQt2rOXtWwvEhlXEstPp28nFhuhiAPYL6EjZVu4=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Sorry for not clarifying this. Upstream removed the `CHANGELOG.md` file without removing it from `setup.py`. Without the patch, building will fail with this error:
```
error: can't copy 'CHANGELOG.md': doesn't exist or not a regular file
```
Link to issue: https://github.com/NanoVNA-Saver/nanovna-saver/issues/579
(Was fixed directly, without PR)

I've added a note about the patch as a comment.
