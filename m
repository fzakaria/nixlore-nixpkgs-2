From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: patchShebangs instead of specifying interpreter at use site
Date: Mon, 24 Oct 2022 06:06:39 +0000
Message-ID: <196140.rc1002907603@nixpkgs.nixlore.dev>
In-Reply-To: <196140.patch.9443d83e6fee@nixpkgs.nixlore.dev>
References: <196140@nixpkgs.nixlore.dev> <196140.patch.9443d83e6fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196140#discussion_r1002907603
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -267,7 +267,7 @@ in
>            Group = "freshrss";
>            StateDirectory = "freshrss";
>            WorkingDirectory = cfg.package;
> -          ExecStart = "${pkgs.php}/bin/php ./app/actualize_script.php";
> +          ExecStart = "./app/actualize_script.php";

Somehow this change did break my updater... not sure why though.

systemd tells me this:
```
Oct 23 12:34:05 hostname systemd[1]: freshrss-updater.service: Cannot add dependency job, ignoring: Unit freshrss-updater.service has a bad unit file setting.
Oct 23 18:04:10 hostname systemd[1]: /etc/systemd/system/freshrss-updater.service:15: Neither a valid executable name nor an absolute path: ./app/actualize_script.php
Oct 23 18:04:10 hostname systemd[1]: freshrss-updater.service: Unit configuration has fatal error, unit will not be started.
```

And yes, the setting `WorkingDirectory=/nix/store/grx4l0y5imn5ib1f61g4rpcm9292lr0z-FreshRSS-1.20.0` is set in the unit and it has the `ExecStart=./app/actualize_script.php`.

When I inspect `/nix/store/grx4l0y5imn5ib1f61g4rpcm9292lr0z-FreshRSS-1.20.0/app/actualize_script.php` it is executable with the shebang `#!/nix/store/qcagvy6rrhaf9hkf0fykimcvgba92kdq-php-with-extensions-8.1.11/bin/php`

Then I tried to stand in the correct working directory and execute:
```
sudo -u freshrss FRESHRSS_DATA_PATH=/var/lib/freshrss ./app/actualize_script.php
```

And this... seems to work...
