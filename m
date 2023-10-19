From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 19 Oct 2023 11:13:23 +0000
Message-ID: <252790.rc1365325686@nixpkgs.nixlore.dev>
In-Reply-To: <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1365325686
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -0,0 +1,267 @@
> [...]
> +    users.groups.ubridge = lib.mkIf cfg.ubridge.enable { };
> +
> +    security.wrappers.ubridge = lib.mkIf cfg.ubridge.enable {
> +      capabilities = "cap_net_raw,cap_net_admin=eip";
> +      group = "ubridge";
> +      owner = "root";
> +      permissions = "u=rwx,g=rx,o=r";
> +      source = "${cfg.ubridge.package}/bin/ubridge";

```suggestion
      source = lib.getExe cfg.ubridge.package;
```
