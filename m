From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/collectd: give plugins option a mergeable type
Date: Mon, 08 Nov 2021 16:16:40 +0000
Message-ID: <141551.rc744881486@nixpkgs.nixlore.dev>
In-Reply-To: <141551.rc744706415@nixpkgs.nixlore.dev>
References: <141551@nixpkgs.nixlore.dev> <141551.rc744706415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141551#discussion_r744881486
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/collectd.nix b/nixos/modules/services/monitoring/collectd.nix
> @@ -98,7 +98,7 @@ in {
>        description = ''
>          Attribute set of plugin names to plugin config segments
>        '';
> -      type = types.attrsOf types.str;
> +      type = attrsOf lines;

Any plugin's configuration must be enclosed by `<Plugin ...>`[...]`</Plugin>` in the final collectd.conf so we have to keep the plugin settings per-plugin.
