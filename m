From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Tue, 13 Jun 2023 07:47:10 +0000
Message-ID: <233386.c1588734165@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1588734165
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently traveling so a bit limited on time. Not sure what the current consensus is. I guess the cleanedConfig "hack" is still the best way to handle the config. We could think about having folders and devices outside of settings, but not sure what the upside of that would be? I like having all the declarative settings inside one option and the documentation renders the same no matter where we have it. 

I didn't understand the point of configuring settings in terms of their aliases, since doing something like this:
```
settings.fsWatcherDelayS = cfg.watchDelay;
```

would override setting fsWatcherDelayS always with the default value of watchDelay. so we would need to change watchDelay into an `nullOr int` and then do something like this:
```
settings.fsWatcherDelayS = lib.mkIf (settings.fsWatcherDelayS == null && cfg.watchDelay != null) cfg.watchDelay;
```
which would cause a infinite recursion? Or we could just override fsWatcherDelay with watchDelay if the later is configured everytime with:
```
settings.fsWatcherDelayS = lib.mkIf (cfg.watchDelay != null) cfg.watchDelay
```
but here I don't like the silent ignoring of fsWatcherDelayS
