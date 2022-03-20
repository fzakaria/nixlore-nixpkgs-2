From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Sun, 20 Mar 2022 16:17:31 +0000
Message-ID: <164372.rc830639620@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc830528594@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc830528594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r830639620
X-GitHub-Login: lockejan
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

I work in the same company as git-team's author and there's no plan to add more completions for years now. I'd rather call for yagni, but I added a comment for clarification anyways.
