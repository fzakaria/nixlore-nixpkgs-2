From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freshrss installation is not working
Date: Tue, 27 Dec 2022 08:20:26 +0000
Message-ID: <207728.c1365704422@nixpkgs.nixlore.dev>
In-Reply-To: <207728@nixpkgs.nixlore.dev>
References: <207728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207728#issuecomment-1365704422
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just migrated from freshrss-via-container to the new nixos module myself and had a similar issue with a non-default dataDir causing permission breakage in the config/updater systemd services. I was able to get around it with these tweaks, which the nixos module seems like it should have some version of:
```
systemd.services.freshrss-config.serviceConfig.ReadWritePaths = [ "/srv/freshrss" ];
systemd.services.freshrss-updater.serviceConfig.ReadWritePaths = [ "/srv/freshrss" ];
```
I'm using sqlite so no DB problems here.

The only other issue I had, completely unrelated to OP, was the third-party extension location breaking. Much like /data, the extension setup expects stuff to get thrown in a subdir of the source path by default. I fixed it with an overlay to inject a new env var which I set in all related services:
```
super.freshrss.overrideAttrs(old: {
  overrideConfig = pkgs.writeText "constants.local.php" ''
    <?php
      define('DATA_PATH', getenv('FRESHRSS_DATA_PATH'));
      define('THIRDPARTY_EXTENSIONS_PATH', getenv('FRESHRSS_THIRDPARTY_EXTENSIONS_PATH'));
  '';
});
```
