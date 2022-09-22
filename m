From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 22 Sep 2022 14:00:22 +0000
Message-ID: <191922.rc977695070@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r977695070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/karma/default.nix b/pkgs/servers/monitoring/karma/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    export HOME=$PWD
> +    export VERSION="v${version}"
> +
> +    # build requires a writable .cache directory, so we'll create a
> +    # temporary writable node_modules dir and link every package to it
> +
> +    # janky, I know, but if I simply link the node_modules stuff here,
> +    # the uiNodeDependencies store path will make it to the derivation, blowing up the closure size to >700MB

```suggestion
    # simply linking the node_modules directory would increase the closure size for uiNodeDependencies by >700MB
```
