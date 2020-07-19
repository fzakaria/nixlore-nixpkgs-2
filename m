From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 21:45:25 +0000
Message-ID: <93450.rc456959266@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc456926337@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc456926337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456959266
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -256,31 +326,33 @@ in {
> [...]
>          createHome = true;
> -        description = "Mediatomb DLNA Server User";
> +        description = "${name} DLNA Server User";
>        };
>      };
>  
> -    networking.firewall = {
> +    networking.firewall.interfaces."${cfg.interface}" = {

Do a quick `grep` for `openFirewall`. For this service I would suggest adding an `openFirewall` option and then do something like this (maybe a bit cleaner, though :smile:):
```
networking.firewall = mkMerge [
  (mkIf (cfg.openFirewall && cfg.interface != "") {
    interfaces."${cfg.interface}" = {
      allowedUDPPorts = [ 1900 cfg.port ];
      allowedTCPPorts = [ cfg.port ];
    };
  })
  (mkIf (cfg.openFirewall && cfg.interface == "") {
      allowedUDPPorts = [ 1900 cfg.port ];
      allowedTCPPorts = [ cfg.port ];
  })
];
```
