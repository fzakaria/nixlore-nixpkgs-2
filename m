From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yewtube: init at 2.9.0, replace mps-youtube
Date: Sun, 08 Jan 2023 20:37:09 +0000
Message-ID: <208214.rc1064198645@nixpkgs.nixlore.dev>
In-Reply-To: <208214.patch.387e803f3071@nixpkgs.nixlore.dev>
References: <208214@nixpkgs.nixlore.dev> <208214.patch.387e803f3071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208214#discussion_r1064198645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yewtube/default.nix b/pkgs/applications/misc/yewtube/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  # https://github.com/pyreadline/pyreadline/issues/74
> +  doCheck = false;
> +
> +  # before check create a directory and redirect XDG_CONFIG_HOME to it
> +  preCheck = ''
> +    mkdir -p check-phase
> +    export XDG_CONFIG_HOME=$(pwd)/check-phase

```suggestion
    HOME=$(mktemp -d)
    export XDG_CONFIG_HOME=$HOME
```
