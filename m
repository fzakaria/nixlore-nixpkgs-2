From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 30 Jun 2021 23:45:34 +0000
Message-ID: <128749.rc661879184@nixpkgs.nixlore.dev>
In-Reply-To: <128749.rc661860579@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.rc661860579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r661879184
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +        # Produce a deterministic tarball
> +        tar -czf $out --owner=0 --group=0 --numeric-owner --format=gnu \
> +            --mtime="@$SOURCE_DATE_EPOCH" --sort=name \
> +            node_modules
> +    else
> +        # Copy all modules into a directory
> +        mkdir $out
> +        cp -r node_modules $out

Sure, it makes sense to follow the conventions since we are having a `bin` (if `exposeBin` is set) as well. Could you also test if you can reproduce the problem that I'm seeing with `exposeBin`?
