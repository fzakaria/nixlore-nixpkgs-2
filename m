From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-ssh: fix Node not patching automatically
Date: Sat, 19 Nov 2022 03:01:31 +0000
Message-ID: <192679.rc1027023073@nixpkgs.nixlore.dev>
In-Reply-To: <192679.rc1016470848@nixpkgs.nixlore.dev>
References: <192679@nixpkgs.nixlore.dev> <192679.rc1016470848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192679#discussion_r1027023073
X-GitHub-Login: Enzime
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

Fixed :+1:
