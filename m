From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qovery-cli: add version test and shell completion
Date: Fri, 09 Sep 2022 10:02:29 +0000
Message-ID: <189816.rc966871166@nixpkgs.nixlore.dev>
In-Reply-To: <189816.patch.6d492c330d17@nixpkgs.nixlore.dev>
References: <189816@nixpkgs.nixlore.dev> <189816.patch.6d492c330d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189816#discussion_r966871166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/qovery-cli/default.nix b/pkgs/tools/admin/qovery-cli/default.nix
> @@ -16,6 +19,20 @@ buildGoModule rec {
> [...]
> 
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd ${pname} \
> +      --bash <($out/bin/${pname} completion bash) \
> +      --fish <($out/bin/${pname} completion fish) \
> +      --zsh <($out/bin/${pname} completion zsh)

Please do not substitute pname wherever possible. Especially in pythonPackages where pname might actually change when normalising the package name, it causes more maintenance time than it saves.
