From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vault: add option to start in dev mode.
Date: Mon, 04 Jul 2022 13:42:51 +0000
Message-ID: <180114.rc913018906@nixpkgs.nixlore.dev>
In-Reply-To: <180114.rc913018603@nixpkgs.nixlore.dev>
References: <180114@nixpkgs.nixlore.dev> <180114.rc913018603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180114#discussion_r913018906
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -186,6 +207,9 @@ in
>          Group = "vault";
>          ExecStart = "${cfg.package}/bin/vault server ${configOptions}";
>          ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
> +        StateDirectory = "vault";
> +        # In `dev` mode vault will put it's token here

Should `StateDirectory` be set when `dev = false`?
