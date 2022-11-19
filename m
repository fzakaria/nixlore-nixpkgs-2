From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-ssh: fix Node not patching automatically
Date: Sat, 19 Nov 2022 03:01:37 +0000
Message-ID: <192679.rc1027023109@nixpkgs.nixlore.dev>
In-Reply-To: <192679.rc1016461300@nixpkgs.nixlore.dev>
References: <192679@nixpkgs.nixlore.dev> <192679.rc1016461300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192679#discussion_r1027023109
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
> @@ -9,29 +9,68 @@
> [...]
> +        echo "Local Node: $nodePath"
> +        nodeVersion=$($nodePath -v)
> +        echo "Local Node Version: $nodeVersion"
> +      fi
> +
> +      if [ "\''${nodeVersion:1:2}" == "${nodeVersion}" ]; then
> +        echo PATCH: replacing $f with $nodePath
> +        rm $f

Fixed :+1:
