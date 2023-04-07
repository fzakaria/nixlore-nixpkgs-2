From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conceal: init at 0.3.2
Date: Fri, 07 Apr 2023 19:01:56 +0000
Message-ID: <225181.rc1160899954@nixpkgs.nixlore.dev>
In-Reply-To: <225181.patch.a360e21d11d5@nixpkgs.nixlore.dev>
References: <225181@nixpkgs.nixlore.dev> <225181.patch.a360e21d11d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225181#discussion_r1160899954
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/conceal/default.nix b/pkgs/applications/misc/conceal/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postInstall = ''
> +    installShellCompletion --bash completions/cnc/cnc.bash
> +    installShellCompletion --fish completions/cnc/cnc.fish
> +    installShellCompletion --zsh completions/cnc/_cnc
> +
> +    installShellCompletion --bash completions/conceal/conceal.bash
> +    installShellCompletion --fish completions/conceal/conceal.fish
> +    installShellCompletion --zsh completions/conceal/_conceal

```suggestion
    installShellCompletion \
      completions/{cnc/cnc,conceal/conceal}.{bash,fish} \
      --zsh completions/{cnc/_cnc,conceal/_conceal}
```
