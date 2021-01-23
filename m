From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sat, 23 Jan 2021 19:23:27 +0000
Message-ID: <110620.rc563189289@nixpkgs.nixlore.dev>
In-Reply-To: <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563189289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hindsight/default.nix b/pkgs/development/tools/hindsight/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # Symlink dependencies, per advice: https://nodejs.org/api/esm.html#esm_no_node_path.
> +    mkdir -p node_modules
> +    _IFS=$IFS
> +    IFS=:
> +    for path in $NODE_PATH; do
> +      ln -s $path/* node_modules/
> +    done
> +    IFS=$_IFS

```suggestion
    IFS=: for path in $NODE_PATH; do
      ln -s $path/* node_modules/
    done
```
