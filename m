From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 08:47:03 +0000
Message-ID: <93450.rc456880952@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456880952
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -256,31 +325,33 @@ in {
> [...]
> +      serviceConfig.ExecStart = "${binaryCommand} --port ${toString cfg.port} ${interfaceFlag} ${configFlag} --home ${cfg.dataDir}";
>        serviceConfig.User = "${cfg.user}";
>      };
>  
> -    users.groups = optionalAttrs (cfg.group == "mediatomb") {
> -      mediatomb.gid = gid;
> +    users.groups = {
> +      "${cfg.group}".gid = gid;

The group should probably become an enum or something instead here.
But I don't know yet how to do that ¯\_(ツ)_/¯
