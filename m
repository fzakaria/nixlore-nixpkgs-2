From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-node-shell: init at 1.6.0
Date: Fri, 08 Jul 2022 10:13:19 +0000
Message-ID: <180670.rc916674876@nixpkgs.nixlore.dev>
In-Reply-To: <180670.patch.8ee452b03a00@nixpkgs.nixlore.dev>
References: <180670@nixpkgs.nixlore.dev> <180670.patch.8ee452b03a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180670#discussion_r916674876
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix b/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "kvaps";
> +    repo = "kubectl-node-shell";
> +    rev = "v${version}";
> +    sha256 = "sha256-dAsNgvHgquXdb2HhLDYLk9IALneKkOxQxKb7BD90+1E=";
> +  };
> +
> +  installPhase = ''
> +    install -m755 ./kubectl-node_shell -D $out/bin/kubectl-node_shell

Missing `runHook preInstall` and `runHook postInstall`
