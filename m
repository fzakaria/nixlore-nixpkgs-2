From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: Add test for VS Code - Remote SSH
Date: Wed, 31 May 2023 14:15:47 +0000
Message-ID: <207646.rc1211793011@nixpkgs.nixlore.dev>
In-Reply-To: <207646.patch.011df7a76bfe@nixpkgs.nixlore.dev>
References: <207646@nixpkgs.nixlore.dev> <207646.patch.011df7a76bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207646#discussion_r1211793011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
> @@ -19,42 +18,49 @@ let
> [...]
>      fi
> 
>      nodeVersion=$($serverNode -v)
>      echo "VS Code Node Version: $nodeVersion"
> 
> -    if [ "\''${nodeVersion:1:2}" != "${nodeVersion}" ]; then
> -      echo "Unsupported VS Code Node version: $nodeVersion", quitting
> +    if ! nodeVersion=$($serverNode -v); then

Does this work? I am not sure
