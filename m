From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 05 Jul 2020 18:38:05 +0000
Message-ID: <92106.rc449906252@nixpkgs.nixlore.dev>
In-Reply-To: <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449906252
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -1,52 +1,52 @@
> [...]
> -            download-dir = downloadDir;
> -            incomplete-dir = incompleteDir;
> +            download-dir = "${cfg.home}/Downloads";
> +            incomplete-dir = "${cfg.home}/.incomplete";
>              incomplete-dir-enabled = true;
> +            rpc-bind-address = "127.0.0.1";
> +            rpc-port = 9091;
> +            umask = 63; # echo $((8#077))

What is this echo comment?
