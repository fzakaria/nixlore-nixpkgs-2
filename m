From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 12 Jul 2023 19:17:32 +0000
Message-ID: <243062.rc1261629710@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1261629710
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ${build_and_copy + /bin/build_and_copy}
> +
> +    export PATH=$PATH:${watcher + /bin}:${server + /bin}
> +
> +    # The two services provided as arguments in the following `parallel` invocation
> +    # could have been inlined quoted scripts, instead of commands. But, that would
> +    # not have worked well with the `--tag` option. It would have resulted in long
> +    # tags that are the entire respective script.

sure it would, eg with `--tagstr '{/}'` and passing the full path to each script. or if you want to provide actual shell scripts,
```
parallel --plus --tagstr '{%%:.*}' '{#.*:}' ::: \
  "first command: ..." \
  "second command: ..."
```
