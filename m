From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] func: init at 1.7.0
Date: Fri, 28 Oct 2022 08:28:57 +0000
Message-ID: <197996.rc1007798988@nixpkgs.nixlore.dev>
In-Reply-To: <197996.patch.51a7e74ed810@nixpkgs.nixlore.dev>
References: <197996@nixpkgs.nixlore.dev> <197996.patch.51a7e74ed810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197996#discussion_r1007798988
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/func/default.nix b/pkgs/applications/networking/cluster/func/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    installShellCompletion --cmd func \
> +      --bash <($out/bin/func completion bash) \
> +      --zsh <($out/bin/func completion zsh)
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/func version | grep ${version} > /dev/null

Depending on who is gonna review or merge, you may need to change this check to be like this one https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/cluster/kyverno/default.nix#L36
