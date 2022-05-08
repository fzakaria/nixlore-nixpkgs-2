From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Sun, 08 May 2022 23:20:05 +0000
Message-ID: <172032.rc867554652@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc867551798@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc867551798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r867554652
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -0,0 +1,147 @@
> [...]
> +      if [ -e "$path" ]; then
> +        args+=" --ignore \"$path\""
> +      else
> +        echo "Skipping non-existent test path '$path'"
> +      fi
> +    done
> +
> +    eval "python $args"

It's essentially a custom version of `pytestCheckHook` due `beets` having hard-to-predict names for plugin tests. The code was extracted from there.

Perhaps I can get rid of the eval though, I will try.
