From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Wed, 13 Sep 2023 02:42:06 +0000
Message-ID: <253548.rc1323867274@nixpkgs.nixlore.dev>
In-Reply-To: <253548.patch.f857cfd5bee8@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.patch.f857cfd5bee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1323867274
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
> @@ -0,0 +1,107 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.rimgo = {
> +      description = "Rimgo";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      environment = (__mapAttrs (_: toString) cfg.settings) // {
> +        PORT = toString cfg.settings.port;
> +        ADRESS = cfg.settings.address;

```suggestion
        ADDRESS = cfg.settings.address;
```
