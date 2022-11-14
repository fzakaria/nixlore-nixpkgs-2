From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Mon, 14 Nov 2022 21:27:13 +0000
Message-ID: <201081.rc1022081995@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1020974101@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1020974101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1022081995
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusctl.nix b/nixos/modules/services/hardware/asusctl.nix
> @@ -0,0 +1,482 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      before = [ "multi-user.target" ];
> +      startLimitIntervalSec = 200;
> +      startLimitBurst = 2;
> +
> +      serviceConfig = {
> +        Environment = "IS_SERVICE=1";
> +        ExecStartPre = "${pkgs.coreutils}/bin/sleep 2";

copied it from the repo but agreed that is is not good so I removed it.
