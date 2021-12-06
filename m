From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Mon, 06 Dec 2021 02:53:00 +0000
Message-ID: <148541.rc762671462@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762430559@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762430559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762671462
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    users = {
> +      users.asf = {
> +        home = cfg.dataDir;
> +        createHome = true;

> So I remove the createHome, and instead pass StateDirectory to the service?

Yes, that is what I suggest.

Creating the directory conditional on the user using the default value is a good move. You don't need to infer anything - just make assumptions and document that the sysadmin needs to provision the directory themselves if they want a different directory:

```nix
    systemd.services = {
      asf = {
        # ...
        serviceConfig = lib.mkMerge [
          {
            User = "asf";
            Group = "asf";
            WorkingDirectory = cfg.dataDir;
            Type = "simple";
            # ...
          }
          (lib.mkIf (cfg.dataDir == "/var/lib/asf") { StateDirectory = "asf"; })
        ];
      };
    };
```

You can set the `description` of `dataDir` to something like this:
> The ASF home directory used to store all repositories. If left as the default value
this directory will automatically be created before the ASF server starts, otherwise
the sysadmin is responsible for ensuring the directory exists with appropriate ownership
and permissions.
