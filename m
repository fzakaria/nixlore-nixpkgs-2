From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: Add test for VS Code - Remote SSH
Date: Wed, 31 May 2023 14:16:41 +0000
Message-ID: <207646.rc1211794453@nixpkgs.nixlore.dev>
In-Reply-To: <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
References: <207646@nixpkgs.nixlore.dev> <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207646#discussion_r1211794453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -14,15 +14,37 @@ if [ ! -f "$ROOT/vscode.nix" ]; then
> [...]
>  fi
>  
> +NIXPKGS_ROOT="$(git rev-parse --show-toplevel)"
> +
> +if [ ! -f "$NIXPKGS_ROOT/nixos/tests/vscode-remote-ssh.nix" ]; then
> +  echo "ERROR: cannot find nixos/tests/vscode-remote-ssh.nix"
> +  exit 1
> +fi

The update script should not touch the tests. We should set this in vscode itself, probably in passthru.
