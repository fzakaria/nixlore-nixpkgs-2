From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: module init
Date: Thu, 19 Jan 2023 18:14:21 +0000
Message-ID: <191911.rc1081647866@nixpkgs.nixlore.dev>
In-Reply-To: <191911.rc1080611103@nixpkgs.nixlore.dev>
References: <191911@nixpkgs.nixlore.dev> <191911.rc1080611103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191911#discussion_r1081647866
X-GitHub-Login: kraem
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

From what i've gathered it should be `default.target` for user services?

edit: i fixed the typo in the meantime
