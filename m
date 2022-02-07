From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: init at 1.10.6
Date: Mon, 07 Feb 2022 00:14:47 +0000
Message-ID: <154477.rc800254118@nixpkgs.nixlore.dev>
In-Reply-To: <154477.patch.f5be6f48ff8e@nixpkgs.nixlore.dev>
References: <154477@nixpkgs.nixlore.dev> <154477.patch.f5be6f48ff8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154477#discussion_r800254118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/glooctl/default.nix b/pkgs/applications/networking/cluster/glooctl/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/glooctl
> +
> +    # Avoid writing to /homeless-shelter
> +    export HOME=$TMP
> +    $out/bin/glooctl completion bash > glooctl.bash
> +    $out/bin/glooctl completion zsh > glooctl.zsh
> +    installShellCompletion glooctl.{bash,zsh}

```suggestion
    export HOME=$TMP
    installShellCompletion --cmd glooctl \
      --bash <($out/bin/glooctl completion bash) \
      --zsh <($out/bin/glooctl completion zsh)
```
