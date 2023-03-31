From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 02:43:49 +0000
Message-ID: <224008.rc1153958410@nixpkgs.nixlore.dev>
In-Reply-To: <224008.rc1153957575@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev> <224008.rc1153957575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#discussion_r1153958410
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -34,13 +35,35 @@ let
> [...]
>        '';
>  
> +      nativeBuildInputs = [ installShellFiles ];
> +
> +      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
> +      completionBash = "complete -C terraform terraform\n";
> +      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/zsh.go
> +      completionZsh =  "autoload -U +X bashcompinit && bashcompinit && complete -C terraform terraform\n";

Changed!
