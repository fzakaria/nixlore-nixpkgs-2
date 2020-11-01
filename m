From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: mutually exclusive services; application to acme
Date: Sun, 01 Nov 2020 19:49:56 +0000
Message-ID: <102387.rc515663875@nixpkgs.nixlore.dev>
In-Reply-To: <102387.patch.0216cac58022@nixpkgs.nixlore.dev>
References: <102387@nixpkgs.nixlore.dev> <102387.patch.0216cac58022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102387#discussion_r515663875
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -834,6 +834,16 @@ in
>        '';
>      };
>  
> +    systemd.mutex = mkOption {
> +      type = types.attrsOf (types.listOf (types.strMatching ".*\\.service"));
> +      default = {};
> +      example = { maintenace = [ "btrfs-balance.service" "btrfs-scrub.service" ]; };

```suggestion
      example = { maintenance = [ "btrfs-balance.service" "btrfs-scrub.service" ]; };
```
