From: "kira64xyz" <kira64xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] er-patcher: init at 1.04-1
Date: Sun, 29 May 2022 00:55:38 +0000
Message-ID: <171172.rc884194792@nixpkgs.nixlore.dev>
In-Reply-To: <171172.patch.1893a3e11aeb@nixpkgs.nixlore.dev>
References: <171172@nixpkgs.nixlore.dev> <171172.patch.1893a3e11aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171172#discussion_r884194792
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/er-patcher/default.nix b/pkgs/tools/games/er-patcher/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    patchShebangs ./er-patcher
> +
> +    runHook postBuild
> +  '';

The shebangs are automatically patched in `fixupPhase` for scripts installed in `$out`, so we don't need to do this manually
```suggestion
```
