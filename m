From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Sat, 19 Mar 2022 21:21:56 +0000
Message-ID: <164372.rc830528594@nixpkgs.nixlore.dev>
In-Reply-To: <164372.patch.34d0b8601c75@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.patch.34d0b8601c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r830528594
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    go run main.go --generate-man-page > $out/${pname}.1
> +    installManPage $out/${pname}.1
> +
> +    go run main.go completion bash > $out/${pname}.bash
> +    installShellCompletion --bash --name ${pname}.bash $out/${pname}.bash

Maybe add a comment to remind future people to check if newer version of upstream have added completion for [other shells](https://github.com/nixos/nixpkgs/blob/1d3edd77efd72a36ce2508d3ba19de3c35452483/pkgs/build-support/setup-hooks/install-shell-files.sh#L81)?
