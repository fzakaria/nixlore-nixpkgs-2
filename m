From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: add version test & shell completion
Date: Sat, 10 Sep 2022 18:38:45 +0000
Message-ID: <189783.rc967688471@nixpkgs.nixlore.dev>
In-Reply-To: <189783.rc967682787@nixpkgs.nixlore.dev>
References: <189783@nixpkgs.nixlore.dev> <189783.rc967682787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189783#discussion_r967688471
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
> @@ -13,15 +19,29 @@ buildGoModule rec {
> [...]
> 
>    postInstall = ''
> -    mv $out/bin/cli $out/bin/doppler
> +    mv $out/bin/cli $out/bin/${pname}
> +    installShellCompletion --cmd ${pname} \
> +      --bash <($out/bin/${pname} completion bash) \
> +      --fish <($out/bin/${pname} completion fish) \
> +      --zsh <($out/bin/${pname} completion zsh)

Done
