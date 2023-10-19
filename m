From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 19 Oct 2023 11:27:28 +0000
Message-ID: <252790.rc1365347562@nixpkgs.nixlore.dev>
In-Reply-To: <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1365347562
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -0,0 +1,267 @@
> [...]
> +          configs_path = "/var/lib/gns3/configs";
> +          images_path = "/var/lib/gns3/images";
> +          projects_path = "/var/lib/gns3/projects";
> +          symbols_path = "/var/lib/gns3/symbols";
> +
> +          ubridge_path = lib.mkIf (cfg.ubridge.enable) "${cfg.ubridge.package}/bin/ubridge";
> +
> +          auth = if cfg.auth.enable then "True" else "False";

[gns3-server uses python3's standard library `configparser` to parse ini files](https://github.com/GNS3/gns3-server/blob/2c5a9ef9b7df738f07c07ad8382e94950ad4fc7b/gns3server/config.py#L25).

[`configparser` is pretty lenient with the format of bools](https://docs.python.org/3/library/configparser.html#supported-datatypes), so we don't really need the capitalization

```suggestion
          auth = lib.boolToString cfg.auth.enable;
```
