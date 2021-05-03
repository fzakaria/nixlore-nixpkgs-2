From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Mon, 03 May 2021 15:48:37 +0000
Message-ID: <120010.rc625181810@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc624972474@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc624972474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r625181810
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,303 @@
> [...]
> +
> +  settings = format.generate "settings.toml" cfg.settings;
> +
> +  configFile = pkgs.writeText "config.toml" ''
> +    ${fileContents settings}
> +
> +    ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
> +  '';

Right, so, this works wonderfully - but I'm not sure how to make the documentation for what's not declared in `sozu.nix` visible & clear to the user.
How do you think should I approach this?

For example:
```nix
{
  services.sozu = {
    # Has description
    enable = true;

    # Has description
    settings = {

      # Has description
      log_level = "debug";

      # Does not have description, since it's not a declared/strictly required option
      metrics = {
        address = "<whatever>";
      };

      # Does not have description, since it's not a declared/strictly required option
      listeners = [
        { protocol = "http"; } { protocol = "https"; } 
      ];
    };
  };
}
```
This works, and is needed to actually set listeners and yada yada up, but that's not at all clear to the user of this service.
Where should I describe this process, if it's freeform?
