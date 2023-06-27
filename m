From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.14.0 -> 4.14.1
Date: Tue, 27 Jun 2023 20:18:23 +0000
Message-ID: <240001.rc1244303617@nixpkgs.nixlore.dev>
In-Reply-To: <240001.rc1242753466@nixpkgs.nixlore.dev>
References: <240001@nixpkgs.nixlore.dev> <240001.rc1242753466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240001#discussion_r1244303617
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -55,18 +55,19 @@ let
>      ln -s -f ${esbuild'}/bin/esbuild ${path}/node_modules/esbuild/bin/esbuild
>    '';
>  
> -  commit = "2798322b03e7f446f59c5142215c11711ed7a427";
> +  # Todo: find a way to get this commit from `src` ?
> +  commit = "70aa1b77226ea40e5d661103de7b354f742a76df";

If the commit is missing it will break display languages (Japanese, Spanish, etc).  For some reason VS Code has a hard dependency on the commit being set for that functionality, although I am not sure why.  :shrug:  

The second reason is that the commit is used in cache busting.  Without the commit you could run into issues where the browser is loading old versions of assets from the cache.

The third reason is that it can be helpful for the commit to be accurate in bug reports especially when they are built outside of our CI as sometimes the version numbers can be unreliable (since they are arbitrarily provided).  For example, the Termux package (not maintained by us) currently shows `0.0.0` for the version for some reason but since we have the commit we still know what the version actually is when bugs are submitted.  It can also be helpful if the bug report comes from a development build although that does not apply here.

**Edit**: for posterity's sake in case someone looks at this comment in the future, I thought about it and I think the reason the commit is required for display languages is that the language bundle has to be generated every time VS Code changes (since the strings may have changed) and the commit provides a mechanism for doing that.
