From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 15 Jan 2021 01:50:59 +0000
Message-ID: <109393.rc557812493@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r557812493
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,166 @@
> [...]
> +        defaultText = "pkgs.bee";
> +        example = "pkgs.bee-unstable";
> +        description = "The package providing the bee binary for the service.";
> +      };
> +
> +      ### NOTE let's call the nix variables the same as bee calls them
> +
> +      config = mkOption {

I would like to introduce you to [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). That RFC might suggest you use something like this:

```
let
  format = pkgs.formats.yaml {};
  configFile = format.generate "bee.yaml" cfg.settings;
in
  options = {
    services.bee.settings = {
      type = format.type;
    };
  };
```

Feel free to ping me if you have questions, but the RFC does a really good job of explaining these ideas.
