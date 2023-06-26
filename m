From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: Support secret options
Date: Mon, 26 Jun 2023 08:49:47 +0000
Message-ID: <239713.rc1241844165@nixpkgs.nixlore.dev>
In-Reply-To: <239713.patch.a138d8e06f92@nixpkgs.nixlore.dev>
References: <239713@nixpkgs.nixlore.dev> <239713.patch.a138d8e06f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239713#discussion_r1241844165
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -216,10 +224,23 @@ in
> [...]
>          serviceConfig = {
>            DynamicUser = true;
>            RuntimeDirectory = "lemmy";
>            ExecStart = "${cfg.server.package}/bin/lemmy_server";
> +          LoadCredential = mkIf (cfg.secretFile != null) "secretFile:${cfg.secretFile}";
> +          PrivateTmp = true; # important to prevent the mergend config from being replaced
> +          MemoryDenyWriteExecute = true;
> +          NoNewPrivileges = true;

Since you have added some hardening options, it would be good if you try to add more of them.  FYI, `systemd-analyze security lemmy.service` is useful for this.  This is not needed for this PR to be merged though.
