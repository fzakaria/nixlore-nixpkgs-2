From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jira-cli-go: init at 0.3.0
Date: Thu, 19 May 2022 09:26:22 +0000
Message-ID: <173440.rc876830134@nixpkgs.nixlore.dev>
In-Reply-To: <173440.patch.bb49701db87b@nixpkgs.nixlore.dev>
References: <173440@nixpkgs.nixlore.dev> <173440.patch.bb49701db87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173440#discussion_r876830134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jira-cli-go/default.nix b/pkgs/development/tools/jira-cli-go/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    $out/bin/jira version | grep ${version} > /dev/null
> +  '';
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    $out/bin/jira completion bash > jira.bash
> +    $out/bin/jira completion zsh > jira.zsh
> +    installShellCompletion jira.{bash,zsh}

```suggestion
    installShellCompletion --cmd jira \
      --bash <($out/bin/jira completion bash) \
      --zsh <($out/bin/jira completion zsh)
```
