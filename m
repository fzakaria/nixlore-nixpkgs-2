From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yazi: init
Date: Sun, 03 Sep 2023 09:09:04 +0000
Message-ID: <253071.rc1314190001@nixpkgs.nixlore.dev>
In-Reply-To: <253071.patch.6b2934d6e906@nixpkgs.nixlore.dev>
References: <253071@nixpkgs.nixlore.dev> <253071.patch.6b2934d6e906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253071#discussion_r1314190001
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    environment.variables.YAZI_CONFIG_HOME = pkgs.linkFarm "yazi" (lib.attrsets.mergeAttrsList (map
> +      (name: lib.optionalAttrs (cfg.settings."${name}" != { }) {
> +        "${name}.toml" = settingsFormat.generate "${name}.toml" cfg.settings."${name}";

```suggestion
        "${name}.toml" = settingsFormat.generate "${name}.toml" cfg.settings.${name};
```
