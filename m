From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Wed, 08 Sep 2021 11:45:58 +0000
Message-ID: <136233.c915163627@nixpkgs.nixlore.dev>
In-Reply-To: <136233@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#issuecomment-915163627
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also have a question to `serviceConfig.StateDirectory`: is there any example you could point me to?
> I never worked with StateDirectories and I had problems finding examples I could work with.

Have a look at [systemd.tmpfiles.rules](https://search.nixos.org/options?channel=unstable&show=systemd.tmpfiles.rules&from=0&size=50&sort=relevance&type=packages&query=systemd.tmpfiles.rules) and https://man7.org/linux/man-pages/man5/tmpfiles.d.5.html

You might be able to get away with symlinking the files needed at runtime:

```nix
[
  "L ${cfg.dataDir} ${pkgs.owncast}/static"
  "L ${cfg.dataDir} ${pkgs.owncast}/webroot"
]
```

Instead of 
```sh
        cp --no-preserve=mode -r ${pkgs.owncast.src}/static ${cfg.dataDir}/
        cp --no-preserve=mode -r ${pkgs.owncast.src}/webroot ${cfg.dataDir}/
```
@aanderse  correct me if I'm wrong.
