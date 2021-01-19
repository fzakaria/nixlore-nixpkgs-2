From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add cgit sub-service
Date: Tue, 19 Jan 2021 08:49:22 +0000
Message-ID: <109915.rc560005207@nixpkgs.nixlore.dev>
In-Reply-To: <109915.patch.90922d4d8e0a@nixpkgs.nixlore.dev>
References: <109915@nixpkgs.nixlore.dev> <109915.patch.90922d4d8e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109915#discussion_r560005207
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/cgit.nix b/nixos/modules/services/web-servers/nginx/cgit.nix
> @@ -0,0 +1,113 @@
> [...]
> +    services.fcgiwrap.socketAddress = "/run/fcgiwrap.cgit.socket";
> +
> +    services.nginx = {
> +      virtualHosts.${cfg.virtualHost} = {
> +        locations."${cfg.location}" = {
> +          extraConfig =
> +          ''
> +            gzip off;

Why do you turn off gzip?
