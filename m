From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Tue, 27 Dec 2022 23:13:05 +0000
Message-ID: <207453.rc1057969760@nixpkgs.nixlore.dev>
In-Reply-To: <207453.rc1057424710@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.rc1057424710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1057969760
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/ulogd.nix b/nixos/modules/services/logging/ulogd.nix
> @@ -0,0 +1,50 @@
> [...]
> +      description = "Ulogd Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-pre.target" ];
> +      before = [ "network-pre.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.ulogd}/bin/ulogd -c ${settingsFile} --verbose --loglevel ${toString cfg.logLevel}";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

What do you mean by this? I read systemd.service(5) and it only seems to suggest that using SIGHUP to trigger a reload might not be the best idea, but nothing else. Removing the line also makes the reload test fail.
