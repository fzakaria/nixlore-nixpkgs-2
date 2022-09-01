From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Thu, 01 Sep 2022 18:50:34 +0000
Message-ID: <184973.rc960996536@nixpkgs.nixlore.dev>
In-Reply-To: <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r960996536
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-autoconfig.nix b/nixos/modules/services/networking/go-autoconfig.nix
> @@ -0,0 +1,66 @@
> [...]
> +  format = pkgs.formats.yaml { };
> +  configFile = format.generate "config.yml" cfg.settings;
> +
> +in {
> +  options = {
> +    services.go-autoconfig = {
> +
> +      enable = mkEnableOption "IMAP/SMTP autodiscover feature for mail clients";

```suggestion
      enable = mkEnableOption (mdDoc "IMAP/SMTP autodiscover feature for mail clients");
```
