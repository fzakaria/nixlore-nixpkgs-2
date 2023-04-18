From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Systemd stage 1: Unhide docs and round out assertions about unsupported features.
Date: Tue, 18 Apr 2023 01:24:42 +0000
Message-ID: <226237.rc1169398456@nixpkgs.nixlore.dev>
In-Reply-To: <226237.rc1169379133@nixpkgs.nixlore.dev>
References: <226237@nixpkgs.nixlore.dev> <226237.rc1169379133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226237#discussion_r1169398456
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/root-initiator.nix b/nixos/modules/services/networking/iscsi/root-initiator.nix
> @@ -185,6 +185,10 @@ in
>          assertion = cfg.loginAll -> cfg.target == null;
>          message = "iSCSI target name is set while login on all portals is enabled.";
>        }
> +      {
> +        assertion = !config.boot.initrd.systemd.enable;
> +        message = "systemd stage does not support iscsi yet.";

Thanks.
