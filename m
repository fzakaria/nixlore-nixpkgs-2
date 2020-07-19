From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Sun, 19 Jul 2020 14:50:40 +0000
Message-ID: <92621.rc456917899@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc454188170@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc454188170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r456917899
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.settings.MusicFolder}' '${cfg.musicFolderPermissions}' '${cfg.user}' '${cfg.group}' - -"
> +    ];
> +
> +    environment.etc."navidrome/settings.json".text = builtins.toJSON (cfg.settings // {
> +      # These settings are always overwritten by NixOS i.e. they are not settable

Oh right, that was pretty stupid: it's recursive. You could use the `apply` argument of `mkOption` to modify the settings after the evaluation but it seems it's not necessary to convert it to a string. I made a quick test with

```{nix}
import ./make-test-python.nix ({ pkgs, ... }: {
  name = "navidrome";

  machine = { ... }: {
    services.navidrome.enable = true;
    services.navidrome.settings = {
      MusicFolder = "/var/music";
      Port = 4535;
    };
  };

  testScript = ''
    machine.wait_for_unit("navidrome")
    machine.wait_for_open_port("4535")
  '';
})
```
and it works. You could add this to `nixos/tests`. Even if it's trivial is good to chek if the nixos module evaluates and there are no errors in the navidrome config file.
