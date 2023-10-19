From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 19 Oct 2023 11:23:47 +0000
Message-ID: <252790.rc1365341584@nixpkgs.nixlore.dev>
In-Reply-To: <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1365341584
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -0,0 +1,267 @@
> [...]
> +        Server = {
> +          appliances_path = "/var/lib/gns3/appliances";
> +          configs_path = "/var/lib/gns3/configs";
> +          images_path = "/var/lib/gns3/images";
> +          projects_path = "/var/lib/gns3/projects";
> +          symbols_path = "/var/lib/gns3/symbols";
> +
> +          ubridge_path = lib.mkIf (cfg.ubridge.enable) "${cfg.ubridge.package}/bin/ubridge";

```suggestion
          ubridge_path = lib.mkIf (cfg.ubridge.enable) (lib.getExe cfg.ubridge.package);
```
