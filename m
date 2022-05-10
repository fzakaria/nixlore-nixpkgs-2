From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliam: init at 1.0.0
Date: Tue, 10 May 2022 17:20:28 +0000
Message-ID: <172361.rc869500444@nixpkgs.nixlore.dev>
In-Reply-To: <172361.patch.ba114515f67a@nixpkgs.nixlore.dev>
References: <172361@nixpkgs.nixlore.dev> <172361.patch.ba114515f67a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172361#discussion_r869500444
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cliam/default.nix b/pkgs/tools/security/cliam/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-s -w"
> +    "-X github.com/securisec/cliam/cli/version.Version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/$pname
> +  '';
> +

cliam looks like it provides completions according to the readme. might be worth adding something like this:
```suggestion
  postInstall = ''
    installShellCompletion --cmd cliam \
      --bash <($out/bin/cliam completion bash) \
      --fish <($out/bin/cliam completion fish) \
      --zsh <($out/bin/cliam completion zsh)
  '';
```
