From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netclient: init at 0.21.0
Date: Tue, 18 Jul 2023 21:44:41 +0000
Message-ID: <244197.rc1267332860@nixpkgs.nixlore.dev>
In-Reply-To: <244197.patch.905349064876@nixpkgs.nixlore.dev>
References: <244197@nixpkgs.nixlore.dev> <244197.patch.905349064876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244197#discussion_r1267332860
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netclient.nix b/nixos/modules/services/networking/netclient.nix
> @@ -0,0 +1,29 @@
> [...]
> +    environment.systemPackages = [ pkgs.netclient ];
> +    systemd.services.netclient = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      description = "Netclient Daemon";
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.netclient}/bin/netclient daemon";

use `lib.getExe` here
```suggestion
        ExecStart = "${lib.getExe pkgs.netclient} daemon";
```
or if you add a `package` option
```suggestion
        ExecStart = "${lib.getExe cfg.package} daemon";
```
