From: "examosa" <examosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Fri, 31 Mar 2023 17:56:07 +0000
Message-ID: <217233.rc1154750114@nixpkgs.nixlore.dev>
In-Reply-To: <217233.patch.7921cbe15b49@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev> <217233.patch.7921cbe15b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#discussion_r1154750114
X-GitHub-Login: examosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/volta/default.nix b/pkgs/development/tools/volta/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-+j3WRpunV+3YfZnyuKA/CsiKr+gOaP2NbmnyoGMN+Mg=";
> +  };
> +
> +  cargoHash = "sha256-g6Ai0QN9cDiNX/YHdMM7/llJ/pCWZtv66wTaKvuN+bE=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [darwin.apple_sdk.frameworks.Security libiconv];
> +

In case you need any help with the completions, I had been working on a derivation for this as well:
```suggestion
  buildInputs = [installShellFiles]
  ++ lib.optionals stdenv.isDarwin [darwin.apple_sdk.frameworks.Security libiconv];

  postInstall = ''
    installShellCompletion --cmd volta \
      --bash <($out/bin/volta completions bash) \
      --fish <($out/bin/volta completions fish) \
      --zsh <($out/bin/volta completions zsh)
  '';
```
