From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 20 Apr 2021 18:09:31 +0000
Message-ID: <119719.rc616926683@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615798197@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615798197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r616926683
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +            --timeout=1200 \
> +            --limit-request-line=8190 \
> +            --bind unix:/run/seahub/gunicorn.sock
> +          '';
> +        };
> +        preStart = ''
> +          if [ ! -d "${seahubDir}" ]; then
> +              mkdir ${seahubDir}

Yes, this was used as a semaphore to trigger initial configuration of the server but this should be better done with a dedicated file in data directory.
