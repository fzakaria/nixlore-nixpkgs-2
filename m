From: "wigust" <wigust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxifier: init at 0.13.0
Date: Sun, 10 Sep 2023 12:40:39 +0000
Message-ID: <254328.rc1320763172@nixpkgs.nixlore.dev>
In-Reply-To: <254328.rc1320756987@nixpkgs.nixlore.dev>
References: <254328@nixpkgs.nixlore.dev> <254328.rc1320756987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254328#discussion_r1320763172
X-GitHub-Login: wigust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmuxifier/package.nix b/pkgs/by-name/tm/tmuxifier/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    # Create directories.
> +    install -m 755 -d $out/bin/
> +    install -m 755 -d $out/share/init
> +
> +    # Perform installation.
> +    install -m 755 bin/tmuxifier $out/bin/
> +    install -m 644 init.fish init.sh init.tcsh $out/share/init
> +    cp -r lib libexec templates $out/share

I tried this, but it breaks the tmuxifier if you install all or at least one $out/lib and $out/libexec

```
~/src/github.com/NixOS/nixpkgs$ result/bin/tmuxifier s mysession
result/bin/tmuxifier: line 34: /nix/store/qqbv9pjp2839rlzgrna1k7r8iv1ylb11-tmuxifier-0.13.0/share/lib/env.sh: No such file or directory

~/src/github.com/NixOS/nixpkgs$ result/bin/tmuxifier s mysession
result/bin/tmuxifier: line 41: tmuxifier-tmux-version: command not found
result/bin/tmuxifier: line 59: tmuxifier-resolve-command-path: command not found
tmuxifier: no such command 's'
```
