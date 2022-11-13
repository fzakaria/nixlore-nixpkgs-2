From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs/stdenv: Document updateScript features
Date: Sun, 13 Nov 2022 00:29:06 +0000
Message-ID: <200951.rc1020822213@nixpkgs.nixlore.dev>
In-Reply-To: <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
References: <200951@nixpkgs.nixlore.dev> <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200951#discussion_r1020822213
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -309,13 +309,51 @@ The attribute can also contain a list, a script followed by arguments to be pass
> [...]
>  The script will be usually run from the root of the Nixpkgs repository but you should not rely on that. Also note that the update scripts will be run in parallel by default; you should avoid running `git commit` or any other commands that cannot handle that.
>  :::
>  
> -For information about how to run the updates, execute `nix-shell maintainers/scripts/update.nix`.
> +`maintainers/scripts/update.nix` also supports automatically creating commits when running it with `--argstr commit true`. Update scripts can opt to override the commit contents by adding `commit` to `supportedFeatures` and [modifying the script accordingly](#var-passthru-updateScript-commit). It might be useful, for example, for including news link in the commit message.
> +
> +##### Supported features {#var-passthru-updateScript-supported-features}
> +###### `commit` {#var-passthru-updateScript-commit}

Maybe we should rename the feature to something like `commitProtocol`, as just `commit` might be confusing (e.g. https://github.com/NixOS/nixpkgs/pull/193248#discussion_r981779706).
