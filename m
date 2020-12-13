From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: allow setuid/setgid syscalls
Date: Sun, 13 Dec 2020 16:56:46 +0000
Message-ID: <103910.rc541962776@nixpkgs.nixlore.dev>
In-Reply-To: <103910.patch.6bab91bbe8be@nixpkgs.nixlore.dev>
References: <103910@nixpkgs.nixlore.dev> <103910.patch.6bab91bbe8be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103910#discussion_r541962776
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -542,7 +542,7 @@ in
>          PrivateMounts = true;
>          # System Call Filtering
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @setuid @swap";
> +        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @swap";

This should probably be made conditional on whether `MAILER = "sendmail"` because when using smtp there is no need to allow `setuid`.
