From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: init
Date: Mon, 26 Dec 2022 21:16:15 +0000
Message-ID: <207106.rc1057346153@nixpkgs.nixlore.dev>
In-Reply-To: <207106.patch.8118e3de43d2@nixpkgs.nixlore.dev>
References: <207106@nixpkgs.nixlore.dev> <207106.patch.8118e3de43d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207106#discussion_r1057346153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -0,0 +1,81 @@
> [...]
> +    systemd.services.gonic = {
> +      description = "Gonic Media Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${pkgs.gonic}/bin/gonic -config-path ${settingsFormat.generate "gonic" cfg.settings}
> +        '';

```suggestion
        ExecStart = "${pkgs.gonic}/bin/gonic -config-path ${settingsFormat.generate "gonic" cfg.settings}";
```
Thats not a multiline setting.
