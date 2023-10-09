From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Mon, 09 Oct 2023 17:58:29 +0000
Message-ID: <259196.rc1350627404@nixpkgs.nixlore.dev>
In-Reply-To: <259196.rc1350552032@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev> <259196.rc1350552032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#discussion_r1350627404
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/systemd-lock-handler/default.nix b/nixos/modules/services/system/systemd-lock-handler/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    package = mkPackageOption pkgs "systemd-lock-handler" { };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.user = {
> +      services.systemd-lock-handler = {
> +        description = "Logind lock event to systemd target translation";
> +        wantedBy = [ "default.target" ];

I’m not sure. I don’t think you _technically_ have to be running a graphical session in order to say `loginctl lock-session`, but then again I don’t know what that could be configured to do in a virtual console :)
