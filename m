From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: Support secret options
Date: Mon, 26 Jun 2023 23:55:56 +0000
Message-ID: <239713.rc1242952869@nixpkgs.nixlore.dev>
In-Reply-To: <239713.rc1241844165@nixpkgs.nixlore.dev>
References: <239713@nixpkgs.nixlore.dev> <239713.rc1241844165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239713#discussion_r1242952869
X-GitHub-Login: Deric-W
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

I added the hardening options from the [example](https://join-lemmy.org/docs/administration/from_scratch.html), before adding additional options I would like to have the tests working again (https://github.com/NixOS/nixpkgs/issues/236890).
