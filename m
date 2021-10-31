From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 22:47:50 +0000
Message-ID: <144037.rc739887249@nixpkgs.nixlore.dev>
In-Reply-To: <144037.r793768273@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.r793768273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739887249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    mkdir build
> +    (cd build && cmake "$src")
> +    cmake --build build
> +
> +    ( # Making a wrapper that binds assets with the executable
> +      printf '#! %s\n' ${esc runtimeShell}
> +      printf 'cd -- %s\n' ${esc (esc assets)}
> +      printf 'exec -a "$0" %s/bin/%s "$@"\n' "'$out'" ${esc (esc unwrappedName)}

```suggestion
      printf '#! %s\n' ${runtimeShell}
      printf 'cd -- %s\n' ${assets}
      printf 'exec -a "$0" %s/bin/%s "$@"\n' "'$out'" ${unwrappedName}
```
Please use cat with an heredoc instead.
