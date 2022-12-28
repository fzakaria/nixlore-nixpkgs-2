From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freshrss installation is not working
Date: Wed, 28 Dec 2022 00:01:16 +0000
Message-ID: <207728.c1366268119@nixpkgs.nixlore.dev>
In-Reply-To: <207728@nixpkgs.nixlore.dev>
References: <207728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207728#issuecomment-1366268119
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xyz00777 `/srv/freshrss` is my custom file path to put the data on a separate disk's existing mount. If you're using it as-is you probably don't have a directory there. You'll want something else that reflects your system. This is my entire related config, minus the extension additions which you don't need:

```
  services = {
    freshrss = {
      enable = true;
      baseUrl = "http://freshrss";
      dataDir = "/srv/freshrss/data";
      defaultUser = "ian";
      passwordFile = "/srv/freshrss/freshrss_admin_phrase";
    };
  };
  systemd.services.freshrss-config = {
    serviceConfig.ReadWritePaths = [ "/srv/freshrss" ];
  };
  systemd.services.freshrss-updater = {
    serviceConfig.ReadWritePaths = [ "/srv/freshrss" ];
    startAt = pkgs.lib.mkForce "hourly";
  };
```

Links to everything in context:
* [services.freshrss](https://codeberg.org/mian/nixos-config/src/commit/e05f8b17a0e113734f4f965f6b1300d7854bf574/box/futaba/services.nix#L73-L80)
* [systemd.services](https://codeberg.org/mian/nixos-config/src/commit/e05f8b17a0e113734f4f965f6b1300d7854bf574/box/futaba/services.nix#L174-L182)
* [overlay to add extensions](https://codeberg.org/mian/nixos-config/src/commit/e05f8b17a0e113734f4f965f6b1300d7854bf574/common/overlays-stable.nix#L9-L17)
