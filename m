From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testkube: init at 1.10.40
Date: Sat, 13 May 2023 17:41:14 +0000
Message-ID: <218462.rc1193018184@nixpkgs.nixlore.dev>
In-Reply-To: <218462.patch.d6deaa9202b4@nixpkgs.nixlore.dev>
References: <218462@nixpkgs.nixlore.dev> <218462.patch.d6deaa9202b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218462#discussion_r1193018184
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/testkube/default.nix b/pkgs/development/tools/testkube/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  vendorSha256 = "sha256-DLh4uKT4/YbA0ZjEZXmryyB5BnlL2XD+8JvHy+Su6pM=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  postInstall = ''
> +    mv $out/bin/main $out/bin/kubectl-testkube
> +  '';

```suggestion
  postInstall = ''
    mv $out/bin/main $out/bin/kubectl-testkube
    installShellCompletion --cmd kubectl-testkube \
      --bash <($out/bin/kubectl-testkube completion bash) \
      --fish <($out/bin/kubectl-testkube completion fish) \
      --zsh <($out/bin/kubectl-testkube completion zsh)
  '';
```
Add shell completion.
