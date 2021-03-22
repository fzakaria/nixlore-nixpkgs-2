From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaycwd: init at 0.0.1
Date: Mon, 22 Mar 2021 19:56:55 +0000
Message-ID: <117176.rc599032112@nixpkgs.nixlore.dev>
In-Reply-To: <117176.patch.ed94d899672e@nixpkgs.nixlore.dev>
References: <117176@nixpkgs.nixlore.dev> <117176.patch.ed94d899672e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117176#discussion_r599032112
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaycwd/default.nix b/pkgs/tools/wayland/swaycwd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    configurePhase = ''
> +        {
> +        echo 'let enabledShells: seq[string] = @${builtins.toJSON enableShells}'
> +        echo 'export enabledShells'
> +        } | tee shells.nim
> +    '';
> +
> +    buildInputs = [ nim ];

This seems to be used at build time. If it is *only* used at build time, it should be changed to:
```suggestion
    nativeBuildInputs = [ nim ];
```
otherwise, the suggestion should be inserted after the existing line instead of replacing it.
