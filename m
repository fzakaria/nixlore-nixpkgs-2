From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Wed, 03 Nov 2021 12:08:37 +0000
Message-ID: <144174.rc741873434@nixpkgs.nixlore.dev>
In-Reply-To: <144174.rc741854446@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.rc741854446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r741873434
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lxd-image-server.nix b/nixos/modules/services/networking/lxd-image-server.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +          ${pkgs.lxd-image-server}/bin/lxd-image-server init
> +        '';
> +
> +        serviceConfig = {
> +          User = "lxd-image-server";
> +          Group = cfg.group;
> +          PermissionsStartOnly = true;

I'm assuming `${pkgs.lxd-image-server}/bin/lxd-image-server init` doesn't actually need to run as `root` as long as all required paths exist and are owned by the appropriate user - is that correct?

If you use `LogsDirectory` and `systemd.tmpfiles.rules` then I believe all file creation is handled and you don't need to run as `root` at all.

If I'm incorrect then you want `ExecStartPre = "+/path/to/pre-start-script";`. Take a look at **Table 1. Special executable prefixes** under https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart= for details.
