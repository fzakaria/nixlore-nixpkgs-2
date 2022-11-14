From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Mon, 14 Nov 2022 21:27:03 +0000
Message-ID: <201081.rc1022081854@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1020974224@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1020974224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1022081854
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusctl.nix b/nixos/modules/services/hardware/asusctl.nix
> @@ -0,0 +1,482 @@
> [...]
> +    };
> +    environment.etc."asusd/profile.conf" = {
> +      source = profileConfigFile;
> +      mode = "0644";
> +    };
> +    environment.etc."asusd/asusd-ledmodes.toml" = {
> +      source = ledModesConfigFile;
> +      mode = "0644";

Unfortunately no. The daemon writes those files on request by the rog-control-center binary provided in the package modifies those files when it is started.
