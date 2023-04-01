From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: update configuration
Date: Sat, 01 Apr 2023 10:48:39 +0000
Message-ID: <208605.rc1155092873@nixpkgs.nixlore.dev>
In-Reply-To: <208605.rc1125766049@nixpkgs.nixlore.dev>
References: <208605@nixpkgs.nixlore.dev> <208605.rc1125766049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208605#discussion_r1155092873
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -589,15 +592,17 @@ in
> [...]
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
> +        RemoveIPC = true;
>          PrivateMounts = true;
>          # System Call Filtering
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @setuid @swap";
> +        SystemCallFilter = [ "~@cpu-emulation @debug @keyring @memlock @mount @obsolete @privileged @resources @setuid" "setrlimit" ];

Fixed!
