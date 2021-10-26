From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Tue, 26 Oct 2021 20:43:18 +0000
Message-ID: <142850.rc736904109@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc736799308@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc736799308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r736904109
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

It is way easier do manually call autopatchelf than creating an extra setup-hook for this.
