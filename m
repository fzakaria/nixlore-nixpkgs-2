From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Tue, 06 Jun 2023 15:50:50 +0000
Message-ID: <233386.c1579025050@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1579025050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Part 2 of RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-1) encourages adding extra options beside `settings` when it makes sense. So I agree with @ncfavier that `devices`, `watch`, etc. would make sense to keep as options.

@Lassulus it shouldn't be a problem if these extra options are implemented in terms of `settings`, something like this:

```
settings.fsWatcherDelayS = cfg.watchDelay;
```

> the horrible `cleanedConfig` hack; I've suggested looking at `options.services.syncthing.settings.isDefined` before to determine whether to enable the syncthing-init service, does that seem like a better idea?

I think `isDefined` is something that should never be used for NixOS modules, because it leads to cases where things can change depending on the priority of options, even though all options are set to the same value, which is very unintuitive.

Most likely this is also the reason upstream why the `cleanedConfig` hack is necessary here, because upstream config behavior changes depending on whether the default is used or the value is set explicitly, even though the values might be the same. This could be caused by the upstream config not providing any way to set the default.

So I think ideally this should be fixed in upstream so that we don't need the `cleanedConfig` hack here, but until then I think it's fine to have it. I like it better than having to rely on `isDefined`.
