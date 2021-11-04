From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Thu, 04 Nov 2021 12:11:39 +0000
Message-ID: <144455.rc742776448@nixpkgs.nixlore.dev>
In-Reply-To: <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r742776448
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -0,0 +1,83 @@
> [...]
> +let
> +  cfg = config.services.twingate;
> +
> +in {
> +
> +  options.services.twingate = {
> +    enable = mkEnableOption "Twingate Client daemon";
> +

```suggestion
    enable = mkEnableOption "Twingate Client daemon";

    settings = mkOption {
      type = (pkgs.formats.json {}).type;
      default = {};
      description = ''
        <insert description to this configuration file here - i couldn't find any references online>
      '';
    };

```
