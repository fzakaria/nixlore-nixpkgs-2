From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane doesn't see sane-airscan
Date: Sun, 30 Aug 2020 10:32:10 +0000
Message-ID: <96635.c683403615@nixpkgs.nixlore.dev>
In-Reply-To: <96635@nixpkgs.nixlore.dev>
References: <96635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96635#issuecomment-683403615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is interesting that there is no /etc/sane

That's not ideal but it's the current way things are designed: When you build your system, it writes to `/etc/set-environment` or alike, a `export SANE_CONFIG_DIR=/nix/store/...` which should contain the files sane uses to find the configs.

Me and others have noticed this is bad design, see https://github.com/NixOS/nixpkgs/issues/90184 and https://github.com/NixOS/nixpkgs/issues/90201 . Perhaps we should write wrappers for `simple-scan` and similar packages that would contain the requested sane config via `SANE_CONFIG_DIR` in these packages' wrappers' environment.

Could you please try running this command, on the same shell you run `scanimage -L`:

```
grep airscan -R $SANE_CONFIG_DIR
```
