From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Wed, 10 Aug 2022 01:27:56 +0000
Message-ID: <185738.rc941928914@nixpkgs.nixlore.dev>
In-Reply-To: <185738.patch.dd5bc77a32be@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.patch.dd5bc77a32be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r941928914
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +let
> +  cfg = config.services.writefreely;
> +  configFile = pkgs.writeText "config.ini" (generators.toINI {} cfg.settings);
> +  settingsFormat = pkgs.formats.json {};
> +in {
> +  options.services.writefreely = {
> +    enable = mkEnableOption "WriteFreely, a clean, Markdown-based publishing platform made for writers. Write together, and build a community.";

```suggestion
    enable = mkEnableOption "WriteFreely, a Markdown-based publishing platform";
```
we don't usually want to copy the blurb of the packages here, only briefly explain what the thing is and what it does.
