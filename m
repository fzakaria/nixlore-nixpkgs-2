From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Fri, 25 Nov 2022 20:49:30 +0000
Message-ID: <197613.rc1032682493@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1032682493
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -1,37 +1,93 @@
> [...]
> +    cd site
> +    yarn config --offline set yarn-offline-mirror ${offlineCache}
> +    fixup_yarn_lock yarn.lock
> +
> +    # node-gyp tries to download always the headers and fails: https://github.com/NixOS/nixpkgs/issues/195404
> +    yarn remove --offline jest-canvas-mock canvas
> +
> +    NODE_ENV=production node node_modules/.bin/vite build --offline

```suggestion
    NODE_ENV=production node node_modules/.bin/vite build
```
