From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig-shell-completions: init at unstable-2023-08-17
Date: Fri, 18 Aug 2023 09:59:07 +0000
Message-ID: <249903.rc1298265678@nixpkgs.nixlore.dev>
In-Reply-To: <249903.patch.aac1ae78740a@nixpkgs.nixlore.dev>
References: <249903@nixpkgs.nixlore.dev> <249903.patch.aac1ae78740a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249903#discussion_r1298265678
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/shell-completions.nix b/pkgs/development/compilers/zig/shell-completions.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    installShellCompletion --bash --name zig.bash _zig.bash
> +    installShellCompletion --zsh --name _zig _zig
> +  '';

```suggestion

    runHook postInstall
  '';
```
