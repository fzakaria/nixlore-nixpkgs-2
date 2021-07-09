From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Fri, 09 Jul 2021 02:35:15 +0000
Message-ID: <119200.rc666631654@nixpkgs.nixlore.dev>
In-Reply-To: <119200.rc664869055@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev> <119200.rc664869055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#discussion_r666631654
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -6,23 +6,96 @@ let
> [...]
> +    mattermostConfWithoutPlugins
> +    (
> +      if mattermostPlugins == null then {}
> +      else {
> +        PluginSettings = {
> +          Enable = true;
> +          EnableUploads = false;
> +          Directory = "${cfg.statePath}/plugins/server";

Good call - I'll look at how to make the plugins directory look more "normal."
