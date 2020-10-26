From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostctl: init at 1.0.14
Date: Mon, 26 Oct 2020 21:24:08 +0000
Message-ID: <100048.rc512277528@nixpkgs.nixlore.dev>
In-Reply-To: <100048.patch.b016ae02e6f5@nixpkgs.nixlore.dev>
References: <100048@nixpkgs.nixlore.dev> <100048.patch.b016ae02e6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100048#discussion_r512277528
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hostctl/default.nix b/pkgs/tools/system/hostctl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildFlagsArray = [ "-ldflags=-s -w -X github.com/guumaster/hostctl/cmd/hostctl/actions.version=${version}" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    $out/bin/hostctl completion bash > hostctl.bash
> +    $out/bin/hostctl completion zsh > hostctl.zsh
> +    installShellCompletion hostctl.{bash,zsh}
> +    # replace above by following once merged https://github.com/NixOS/nixpkgs/pull/83630

#83630 is merged.
