From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Fri, 13 Jan 2023 16:18:04 +0000
Message-ID: <209725.rc1069653149@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064312723@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064312723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1069653149
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    services.nginx = {
> +      enable = true;
> +      virtualHosts."${cfg.vhost}" = mkMerge [
> +        (mkIf (cfg.useACMEHost != null) {
> +          forceSSL = true;
> +          useACMEHost = cfg.useACMEHost;
> +        })

At this point, is it recommended to forward options at all? All of these could be set directly on the nginx vhost too, so the only use I see in option forwarding is if it simplifies it to some degree. Or should I set `forceSSL` and `useACME` by default and let users opt-out explicitly?
