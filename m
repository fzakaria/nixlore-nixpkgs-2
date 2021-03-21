From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Sun, 21 Mar 2021 11:57:41 +0000
Message-ID: <113994.rc598267741@nixpkgs.nixlore.dev>
In-Reply-To: <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r598267741
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -0,0 +1,159 @@
> [...]
> +      };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ cfg.listen.port ];
> +    };
> +
> +    users.users = mkIf (cfg.user == "calibre-web") {
> +      calibre-web = {

```suggestion
      calibre-web = {
        isSystemUser = true;
```
