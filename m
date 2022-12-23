From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Fri, 23 Dec 2022 19:36:49 +0000
Message-ID: <207453.rc1056621555@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1056621555
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/ulogd.nix b/nixos/modules/services/logging/ulogd.nix
> @@ -0,0 +1,48 @@
> [...]
> +    systemd.services.ulogd = with pkgs; {
> +      description = "Ulogd Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-pre.target" ];
> +      before = [ "network-pre.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.ulogd}/bin/ulogd -c ${settingsFile} --verbose --loglevel ${toString cfg.logLevel}";

is `--verbose` something that a user would like to override?
