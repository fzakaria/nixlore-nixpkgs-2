From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zrepl: note about systemd unit, add snapshot test
Date: Wed, 30 Mar 2022 01:58:43 +0000
Message-ID: <166291.rc838048182@nixpkgs.nixlore.dev>
In-Reply-To: <166291.patch.77a984fcc8f1@nixpkgs.nixlore.dev>
References: <166291@nixpkgs.nixlore.dev> <166291.patch.77a984fcc8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166291#discussion_r838048182
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/zrepl.nix b/nixos/modules/services/backup/zrepl.nix
> @@ -38,16 +38,36 @@ in
> [...]
>          Restart = "on-failure";
> +        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
> +        RestrictNamespaces = "true";
> +        RestrictRealtime = "yes";
> +        RuntimeDirectory = "zrepl zrepl/stdinserver";
> +        RuntimeDirectoryMode = "0700";
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = "~ @mount @cpu-emulation @keyring @module @obsolete @raw-io @debug @clock @resources";

Have you tried adding `@privileged` (https://github.com/zrepl/zrepl/blob/012192916455086938db55b34dde1b76c914b002/dist/systemd/zrepl.service#L28)? We're not Ubuntu 18.04, so it should be safe, maybe-probably?
