From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 15 Jan 2021 02:11:23 +0000
Message-ID: <109414.rc557818587@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc557799534@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc557799534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r557818587
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,130 @@
> [...]
> +      description = "galene";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ pkgs.galene ];
> +
> +      preStart =
> +        ''
> +          mkdir -m 0700 -p ${cfg.stateDir}

`systemd-tmpfiles` is a much better solution than `mkdir`. With what you have here `mkdir` will fail the first time around because there are no permissions for the `galene` user to create `/var/lib/galene`.

Even better than `systemd-tmpfiles`, though, would be to utilize `StateDirectory`, like so:
```
options = {
  services.galene = {
    stateDir = mkOption {
      default = "/var/lib/galene";
      type = types.str;
      description = ''
        The directory where Galene stores its internal state. If left as the default
        value this directory will automatically be created before the Galene server
        starts, otherwise the sysadmin is responsible for ensuring the directory
        exists with appropriate ownership and permissions.
      '';
    };
  };
};
config = mkIf cfg.enable {
  systemd.services.galene = {
    ...
    serviceConfig = [
      { Type = "simple";
        User = cfg.user;
        Group = cfg.group;
        ...
      }
      (mkIf (cfg.stateDir == "/var/lib/galene") { StateDirectory = "galene"; })
    ];
  };
}
```
