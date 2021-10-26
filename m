From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Tue, 26 Oct 2021 19:32:52 +0000
Message-ID: <142850.rc736857021@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc736799308@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc736799308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r736857021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/completions-hook.sh b/pkgs/development/tools/build-managers/scala-cli/completions-hook.sh
> @@ -0,0 +1,15 @@
> [...]
> +function install_completions(){
> +  # hack to ensure the completion function looks right
> +  # as $0 is used to generate the compdef directive
> +  PATH="$out/bin:$PATH"
> +
> +  for shell in zsh bash; do
> +    scala-cli completions "$shell" > "completions_$shell"
> +    installShellCompletion --name _scala-cli "--$shell" "completions_$shell"

Didn't think about that. Can we overwrite postFixup?
