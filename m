From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Tue, 06 Jul 2021 20:49:52 +0000
Message-ID: <119200.rc664869055@nixpkgs.nixlore.dev>
In-Reply-To: <119200.patch.ed433842ae4d@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev> <119200.patch.ed433842ae4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#discussion_r664869055
X-GitHub-Login: mohe2015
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

I think at least these two options should always be set as otherwise you can't install plugins even if mutableConfig is true as the official plugin directory is read only.
