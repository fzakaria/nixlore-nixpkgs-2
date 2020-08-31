From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications over-scaled on HiDPI display
Date: Mon, 31 Aug 2020 21:32:20 +0000
Message-ID: <96055.c684053004@nixpkgs.nixlore.dev>
In-Reply-To: <96055@nixpkgs.nixlore.dev>
References: <96055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96055#issuecomment-684053004
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I check the settings by `env` or `echo`:

```
echo $QT_SCREEN_SCALE_FACTORS
DisplayPort-0=2;DisplayPort-1=2;DisplayPort-2=2;
```

There is no hidden configuration, just the environment. However, it is possible that programs will get a different environment depending on how they are started because some things are launched via D-Bus and inherit the environment from there. The environments are supposed to be synchronized, but it's hard to rule out a problem.

There is a lot of good information in [this blog post](https://pointieststick.com/2020/07/08/high-dpi-update/). It looks like this is not a NixOS specific issue, but something that many people are struggling with using Plasma and Qt >= 5.14.
