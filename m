From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Fri, 13 Jan 2023 16:28:25 +0000
Message-ID: <209725.rc1069663124@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064312723@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064312723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1069663124
X-GitHub-Login: pennae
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

having a single "secure/insecure" that sets a few defaults is fine. forwarding more should probably use the vhost options submodule types (eg `services/web-servers/nginx/vhost-options.nix`), or avoid that surface if their setup isn't so complicated that inspecting vhost options is helpful.

as for defaulting: we'd say the core purpose of modules is make common things easy (and hard things possible). if it's very unlikely that anyone would want to deploy this service on http only that's totally acceptable. this does look like something that's also useful on a home network that won't necessarily be globally routable, so not defaulting to TLS seems like the nicer thing to do.
