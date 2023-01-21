From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: module init
Date: Sat, 21 Jan 2023 12:42:19 +0000
Message-ID: <191911.rc1083285545@nixpkgs.nixlore.dev>
In-Reply-To: <191911.rc1080611103@nixpkgs.nixlore.dev>
References: <191911@nixpkgs.nixlore.dev> <191911.rc1080611103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191911#discussion_r1083285545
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

Actually it hit me just now that this depends on my user being in the group `input`. Maybe this should be changed to a system wide service and be ran as root instead?
