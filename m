From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: init at 0.4.19
Date: Thu, 29 Oct 2020 04:00:05 +0000
Message-ID: <100638.rc513939904@nixpkgs.nixlore.dev>
In-Reply-To: <100638.patch.7ee6eb7e1d81@nixpkgs.nixlore.dev>
References: <100638@nixpkgs.nixlore.dev> <100638.patch.7ee6eb7e1d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100638#discussion_r513939904
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipcat/default.nix b/pkgs/applications/misc/clipcat/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    installShellCompletion --bash --name clipcat-menu         completions/bash-completion/completions/clipcat-menu
> +    installShellCompletion --fish --name clipcat-menu.fish    completions/fish/completions/clipcat-menu.fish
> +    installShellCompletion --zsh  --name _clipcat-menu        completions/zsh/site-functions/_clipcat-menu
> +
> +    installShellCompletion --bash --name clipcat-notify       completions/bash-completion/completions/clipcat-notify
> +    installShellCompletion --fish --name clipcat-notify.fish  completions/fish/completions/clipcat-notify.fish
> +    installShellCompletion --zsh  --name _clipcat-notify      completions/zsh/site-functions/_clipcat-notify

I think you can use glob here:
```
installShellCompletion --bash completions/bash-completion/completions/*
installShellCompletion --fish completions/fish/completions/*
installShellCompletion --zsh completions/zsh/site-functions/*
```
not blocking for merge though
