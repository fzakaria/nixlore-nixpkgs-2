From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Tue, 28 Dec 2021 14:02:30 +0000
Message-ID: <152333.rc775922699@nixpkgs.nixlore.dev>
In-Reply-To: <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775922699
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
> @@ -0,0 +1,91 @@
> [...]
> +      path = cfg.path;
> +      serviceConfig = {
> +        Type = "simple";
> +        User = user;
> +        Group = group;
> +        WorkingDirectory = "${webhook}";
> +        ExecStart = ''
> +          ${webhook}/bin/webhook -hooks ${configFile} ${lib.concatStringsSep " " cfg.extraOptions}

this should be escaped for systemd (much like one would escape args for shells):
```suggestion
          ${webhook}/bin/webhook -hooks ${configFile} ${lib.concatMapStringsSep " " toJSON cfg.extraOptions}
```
(toJSON just so happens to create the correct string escaping for systemd)
