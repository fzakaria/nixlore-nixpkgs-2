From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linode-cli: enable/add test; add bash auto-completion
Date: Tue, 20 Apr 2021 21:32:28 +0000
Message-ID: <119954.rc617046370@nixpkgs.nixlore.dev>
In-Reply-To: <119954.rc617029802@nixpkgs.nixlore.dev>
References: <119954@nixpkgs.nixlore.dev> <119954.rc617029802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119954#discussion_r617046370
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -48,14 +49,21 @@ buildPythonApplication rec {
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/linode-cli --skip-config --version | grep ${version} > /dev/null
> +  '';
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    installShellCompletion --bash --name linode-cli.bash <($out/bin/linode-cli --skip-config completion bash)

Done.
