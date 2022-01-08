From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phosh: add Phosh, the Phone Shell
Date: Sat, 08 Jan 2022 03:10:47 +0000
Message-ID: <153940.rc780624552@nixpkgs.nixlore.dev>
In-Reply-To: <153940.patch.e0daeb01a780@nixpkgs.nixlore.dev>
References: <153940@nixpkgs.nixlore.dev> <153940.patch.e0daeb01a780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153940#discussion_r780624552
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    programs.phosh.enable = true;
> +
> +    systemd.defaultUnit = "graphical.target";
> +    # Inspired by https://gitlab.gnome.org/World/Phosh/phosh/-/blob/main/data/phosh.service
> +    systemd.services.phosh = {

Can we also start this service as if the user had the group "feedbackd" (needed for feedbackd to work)?
