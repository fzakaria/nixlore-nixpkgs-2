From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Fri, 02 Jun 2023 11:02:59 +0000
Message-ID: <235419.rc1214231588@nixpkgs.nixlore.dev>
In-Reply-To: <235419.patch.437ed5aa5967@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev> <235419.patch.437ed5aa5967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#discussion_r1214231588
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-server.nix b/nixos/modules/services/networking/frp-server.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      etc."frps.ini".source = settingsFormat.generate "frps.ini" cfg.settings;
> +    };
> +    systemd.services = {
> +      frp-server = {
> +        wants = [ "network.target" ];

```suggestion
```

not needed, see `man systemd.special`
