From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Sun, 05 Nov 2023 16:22:27 +0000
Message-ID: <255023.rc1382604763@nixpkgs.nixlore.dev>
In-Reply-To: <255023.rc1382407652@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.rc1382407652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1382604763
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
> @@ -0,0 +1,173 @@
> [...]
> +        ExecStart = "${lib.getExe cfg.package}";
> +        RuntimeDirectory = "tailscale-nginx-auth";
> +        User = cfg.user;
> +        Group = cfg.group;
> +
> +
> +        BindReadOnlyPaths = [
> +          "/nix/store"

Yes, it should still keep the service from stealing all your data in .e.g. /var/lib, but I am happy to remove it if required.
