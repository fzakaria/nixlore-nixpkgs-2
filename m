From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isso: added generation of javascript files, added module
Date: Sat, 07 Aug 2021 16:03:23 +0000
Message-ID: <132974.rc684649246@nixpkgs.nixlore.dev>
In-Reply-To: <132974.patch.86296623c678@nixpkgs.nixlore.dev>
References: <132974@nixpkgs.nixlore.dev> <132974.patch.86296623c678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132974#discussion_r684649246
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +
> +        DynamicUser = true;
> +        ExecStart = ''
> +          ${pkgs.isso}/bin/isso

We should write down in some docs this is good enough for small deployments and real deployments might require a real server, e.g. uWSGI/etc.
