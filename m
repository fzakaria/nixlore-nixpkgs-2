From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remote-ssh: fix Node not patching automatically
Date: Sun, 13 Mar 2022 07:48:04 +0000
Message-ID: <163797.rc825407080@nixpkgs.nixlore.dev>
In-Reply-To: <163797.rc825315693@nixpkgs.nixlore.dev>
References: <163797@nixpkgs.nixlore.dev> <163797.rc825315693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163797#discussion_r825407080
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
> @@ -9,29 +9,61 @@
> [...]
> -        ln -s ''$localNodePath ''$f
> +    echo "VS Code Node: $f"
> +
> +    # Check if VS Code Server has a non-working Node or the wrong version of Node
> +    if ! nodeVersion=$($f -v) || [ "\''${nodeVersion:1:2}" != "14" ]; then
> +      echo "VS Code Node Version: $nodeVersion"
> +
> +      nodePath=$(nix-build "<nixpkgs>" -A nodejs-14_x --no-out-link)/bin/node

Fixed :+1:
