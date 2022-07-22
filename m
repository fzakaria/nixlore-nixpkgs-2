From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alire: init at 1.3-dev
Date: Fri, 22 Jul 2022 09:38:32 +0000
Message-ID: <182418.rc927479448@nixpkgs.nixlore.dev>
In-Reply-To: <182418.patch.93d11e5167a4@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev> <182418.patch.93d11e5167a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418#discussion_r927479448
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  OS = if stdenv.isDarwin then "macOS" else null;
> +
> +  nativeBuildInputs = [ gnat gprbuild ];
> +
> +  buildPhase = ''
> +    gprbuild -j0 -P alr_env
> +  '';

Please add `runHook`.

```suggestion
  buildPhase = ''
    runHook preBuild
    
    gprbuild -j0 -P alr_env
    
    runHook postBuild
  '';
```
