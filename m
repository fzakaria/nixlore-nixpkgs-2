From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pantheon-tweaks
Date: Thu, 26 Aug 2021 05:49:45 +0000
Message-ID: <115222.c906114207@nixpkgs.nixlore.dev>
In-Reply-To: <115222@nixpkgs.nixlore.dev>
References: <115222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115222#issuecomment-906114207
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> only the force darkmode did not work in minder program.

Tested `minder` 1.13.1 on both elementary OS (installed via appcenter) and NixOS (btw minder in Nixpkgs seems out-of-date, just opened a PR: https://github.com/NixOS/nixpkgs/pull/135787), I guess this should be an issue to minder, as minder is trying to read information from `prefers-color-scheme` of granite (https://github.com/elementary/granite/pull/319, https://github.com/phase1geo/Minder/commit/9a27fb76fdc8943b00b155d92032a76e8520cd2e), so it should respect settings from switchboard-plug-pantheon-shell, while what pantheon-tweaks does is (I guess) setting `gtk-application-prefer-dark-theme` under you gtk config file and I am not sure how `minder` handle this. You can check this with:

```
$ dconf dump /org/freedesktop/ | grep prefers-color-scheme
$ cat ~/.config/gtk-3.0/settings.ini | grep gtk-application-prefer-dark-theme
```

![2021-08-26 13-34-30 的屏幕截图](https://user-images.githubusercontent.com/20080233/130906637-4b301635-40db-41b0-8204-a068f1cae08b.png)

> maybe it could be enabled by an option like `services.pantheon.tweaks.enable = true;`?

I am not sure as this is not an *official* part of Pantheon. I guess it should be okay to do this.
