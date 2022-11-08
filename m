From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-ssh: fix Node not patching automatically
Date: Tue, 08 Nov 2022 11:03:05 +0000
Message-ID: <192679.rc1016470848@nixpkgs.nixlore.dev>
In-Reply-To: <192679.patch.1addcfec0404@nixpkgs.nixlore.dev>
References: <192679@nixpkgs.nixlore.dev> <192679.patch.1addcfec0404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192679#discussion_r1016470848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
> @@ -9,29 +9,68 @@
> [...]
> -    localNodePath=''$(which node)
> -    if [ -x "''$localNodePath" ]; then
> -      localNodeVersion=''$(node -v)
> -      if [ "\''${localNodeVersion:1:2}" = "12" ]; then
> -        echo PATCH: replacing ''$f with ''$localNodePath
> -        rm ''$f
> -        ln -s ''$localNodePath ''$f
> +    d="$HOME/.vscode-server/bin/$COMMIT_ID"

Can we use more descriptive variables?
