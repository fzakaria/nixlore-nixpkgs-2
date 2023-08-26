From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Sat, 26 Aug 2023 22:40:09 +0000
Message-ID: <242467.rc1306573076@nixpkgs.nixlore.dev>
In-Reply-To: <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1306573076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/soft-serve.nix b/nixos/modules/services/misc/soft-serve.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
> +      "L+ ${stateDir}/config.yaml - - - - ${configFile}"
> +    ];
> +
> +    systemd.services.soft-serve = {
> +      description = "Soft Serve git server 🍦";

```suggestion
      description = "Soft Serve git server";
```
descriptions and the like should be emoji free otherwise it might show placeholder characters on some terminals
