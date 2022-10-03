From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: add nginx configuration
Date: Mon, 03 Oct 2022 19:17:35 +0000
Message-ID: <191061.rc986138076@nixpkgs.nixlore.dev>
In-Reply-To: <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
References: <191061@nixpkgs.nixlore.dev> <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191061#discussion_r986138076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -441,6 +449,293 @@ in {
> [...]
> +            proxy_set_header Connection                 'upgrade';
> +
> +            proxy_http_version                          1.1;
> +          '';
> +        };
> +
> +        # Bypass PeerTube for performance reasons.
> +        locations."~ ^/client/(assets/images/(icons/icon-36x36\.png|icons/icon-48x48\.png|icons/icon-72x72\.png|icons/icon-96x96\.png|icons/icon-144x144\.png|icons/icon-192x192\.png|icons/icon-512x512\.png|logo\.svg|favicon\.png|default-playlist\.jpg|default-avatar-account\.png|default-avatar-account-48x48\.png|default-avatar-video-channel\.png|default-avatar-video-channel-48x48\.png))$" = {

Can we break this line somewhere?
