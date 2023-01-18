From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: module init
Date: Wed, 18 Jan 2023 22:08:43 +0000
Message-ID: <191911.rc1080611103@nixpkgs.nixlore.dev>
In-Reply-To: <191911.patch.a6a168353549@nixpkgs.nixlore.dev>
References: <191911@nixpkgs.nixlore.dev> <191911.patch.a6a168353549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191911#discussion_r1080611103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.ydotool ];
> +
> +    systemd.user.services.ydotoold = {
> +      description = "Starts ydotoold service";
> +      wantedBy = [ "defaul.target" ];

This should be multi-user.target
