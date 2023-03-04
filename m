From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: module init
Date: Sat, 04 Mar 2023 17:22:25 +0000
Message-ID: <191911.rc1125504661@nixpkgs.nixlore.dev>
In-Reply-To: <191911.rc1080611103@nixpkgs.nixlore.dev>
References: <191911@nixpkgs.nixlore.dev> <191911.rc1080611103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191911#discussion_r1125504661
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

As the ydotool client uses `XDG_RUNTIME_DIR` i didn't change it back to a system service, but added documentation about the user needing to be in the `input` group.
