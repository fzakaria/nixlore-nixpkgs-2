From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 03 May 2021 17:17:48 +0000
Message-ID: <104457.rc625236697@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r625236697
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,557 @@
> [...]
> +          description = "public-inbox configuration.";
> +          type = types.submodule {
> +            freeformType = iniAttrs;
> +            options.css = mkOption {
> +              type = with types; listOf str;
> +              default = [];
> +              description = "The local path name of a CSS file for the PSGI web interface.";
> +            };

How about removing these `options.publicinbox = mkOption` and instead just declaring the suboptions directly:
```nix
    settings = mkOption {
      type = types.submodule {
        freeformType = gitIni.type;
        options.publicinbox.css = mkOption {
          type = with types; listOf str;
          default = [];
          description = "The local path name of a CSS file for the PSGI web interface.";
        };
```

Then you also shouldn't need to define the `iniAttrs` stuff above.
