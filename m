From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/botamusique: init
Date: Sat, 22 May 2021 22:47:31 +0000
Message-ID: <121626.rc637459063@nixpkgs.nixlore.dev>
In-Reply-To: <121626.patch.59e5ff4b29a8@nixpkgs.nixlore.dev>
References: <121626@nixpkgs.nixlore.dev> <121626.patch.59e5ff4b29a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121626#discussion_r637459063
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/botamusique.nix b/nixos/modules/services/audio/botamusique.nix
> @@ -0,0 +1,114 @@
> [...]
> +  format = pkgs.formats.ini {};
> +  configFile = format.generate "botamusique.ini" cfg.settings;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ hexa ];
> +
> +  options.services.botamusique = {
> +    enable = mkEnableOption "botamusique";

Do you mind expanding this description, usually nice to give a concise description of the package and what enabling the service does
```suggestion
    enable = mkEnableOption "Enable botamusique service to play youtube or sound on mumble.";
```
