From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deltachat-desktop: init at unstable-2021-08-04
Date: Sun, 18 Jul 2021 17:43:16 +0000
Message-ID: <130561.rc671874892@nixpkgs.nixlore.dev>
In-Reply-To: <130561.patch.8959f1d2e822@nixpkgs.nixlore.dev>
References: <130561@nixpkgs.nixlore.dev> <130561.patch.8959f1d2e822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130561#discussion_r671874892
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    runHook preBuild
> +
> +    export HOME=$TEMP
> +
> +    cp -r ${nodeDependencies}/lib/node_modules .
> +    chmod -R u+w node_modules
> +    # FIXME: we should not rely on prebuilt libdeltachat
> +    # rm -r node_modules/deltachat-node/prebuilds

I will work on this next but it will require upstream changes. See https://github.com/deltachat/deltachat-node/issues/509.
The package works as is so we can merge before I'm done with that.
