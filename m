From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Sat, 01 Oct 2022 19:22:13 +0000
Message-ID: <191231.rc985135479@nixpkgs.nixlore.dev>
In-Reply-To: <191231.patch.4b060d7bb940@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.patch.4b060d7bb940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r985135479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/birdsitelive.nix b/nixos/modules/services/web-apps/birdsitelive.nix
> @@ -0,0 +1,447 @@
> [...]
> +      else
> +        builtins.toJSON v;
> +    in toJsonSec' { };
> +
> +  configFile = pkgs.runCommand "appsettings.json" {
> +      value = toJsonSec cfg.settings;
> +      passAsFile = [ "value" ];
> +    } ''${pkgs.jq}/bin/jq . "$valuePath" >$out'';

```suggestion
  configFile = pkgs.runCommand "appsettings.json" {
      nativeBuildInputs = with pkgs; [ jq ];
      value = toJsonSec cfg.settings;
      passAsFile = [ "value" ];
    } "jq . "$valuePath" >$out";
```
this is better for cross.
