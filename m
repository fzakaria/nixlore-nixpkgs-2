From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Tue, 23 Aug 2022 20:20:35 +0000
Message-ID: <188035.rc953074772@nixpkgs.nixlore.dev>
In-Reply-To: <188035.r1082791186@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.r1082791186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953074772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/generic.nix b/pkgs/development/tools/gomod2nix/generic.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  passthru = builder;
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform == stdenv.targetPlatform) ''
> +    $out/bin/gomod2nix completion bash > gomod2nix.bash
> +    $out/bin/gomod2nix completion fish > gomod2nix.fish
> +    $out/bin/gomod2nix completion zsh > _gomod2nix
> +    installShellCompletion gomod2nix.{bash,fish} _gomod2nix

```suggestion
    installShellCompletion --cmd gomod2nix \
      --bash <($out/bin/gomod2nix completion bash)
      --fish <($out/bin/gomod2nix completion fish)
      --zsh <($out/bin/gomod2nix completion zsh)
```
