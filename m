From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra: init at 0.13.3
Date: Sun, 05 Jun 2022 09:35:50 +0000
Message-ID: <176009.rc889671799@nixpkgs.nixlore.dev>
In-Reply-To: <176009.patch.73bd0e02cb2e@nixpkgs.nixlore.dev>
References: <176009@nixpkgs.nixlore.dev> <176009.patch.73bd0e02cb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176009#discussion_r889671799
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/infra/default.nix b/pkgs/applications/networking/cluster/infra/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # panic: mkdir /homeless-shelter: permission denied
> +  #
> +  # goroutine 1 [running]:
> +  # github.com/infrahq/infra/internal/cmd.init.0()
> +  #         github.com/infrahq/infra/internal/cmd/agent.go:27 +0xa5
> +  # FAIL    github.com/infrahq/infra/internal/cmd   0.017s
> +  # FAIL
> +  doCheck = false;

Could you test with `preCheck = "export HOME=$(mktemp -d)";`?
