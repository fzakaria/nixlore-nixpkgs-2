From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-ssh: fix Node not patching automatically
Date: Sat, 19 Nov 2022 03:57:10 +0000
Message-ID: <192679.rc1027029594@nixpkgs.nixlore.dev>
In-Reply-To: <192679.rc1016457386@nixpkgs.nixlore.dev>
References: <192679@nixpkgs.nixlore.dev> <192679.rc1016457386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192679#discussion_r1027029594
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
> @@ -9,29 +9,68 @@
> [...]
> -          ln -s $HOME/.vscode/extensions $HOME/.vscode-server/
> +          ln -s $HOME/.vscode/extensions $HOME/.vscode-server/extensions
>          fi
>        fi
>      ''}
> -  '';
> +
> +    echo "Checking $VSCH_LOGFILE''; # Don't add a trailing newline as we only matched part of a command

I've changed it to match on a full line comment `# Start the server` instead
