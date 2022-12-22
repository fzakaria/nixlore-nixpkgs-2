From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 22 Dec 2022 01:05:42 +0000
Message-ID: <201562.rc1054988596@nixpkgs.nixlore.dev>
In-Reply-To: <201562.r1226974059@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.r1226974059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054988596
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.osquery ];
> +    systemd.services.osqueryd = {
> +      after = [ "network.target" "syslog.service" ];
> +      description = "The osquery daemon";
> +      preStart = ''
> +        mkdir -p ${escapeShellArg cfg.flags.logger_path}

Sounds like something that should be done as part of systemd.
`LogDirectory = [ cfg.flags.logger_path ]` IMHO.
