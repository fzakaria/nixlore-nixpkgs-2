From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lower than expected battery life on NixOS
Date: Wed, 18 Jan 2023 12:59:18 +0000
Message-ID: <211345.c1387032707@nixpkgs.nixlore.dev>
In-Reply-To: <211345@nixpkgs.nixlore.dev>
References: <211345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211345#issuecomment-1387032707
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If y'all running power-profiles-daemon with tlp then keep in mind that they conflict with each other. Personally, I prefer tlp so disable p-p-d with

```
services.power-profiles-daemon.enable = false;
```

Also, try running thermald, which should improve thermals, in some cases INCREASE performance and reduce power draw.

```
services.thermald.enable = true;
```

While tlp has mostly good config by default, try changing its governor and turbo boost settings.

```
services.tlp = {
  settings = {
    CPU_BOOST_ON_AC = 1;
    CPU_BOOST_ON_BAT = 0;
    CPU_SCALING_GOVERNOR_ON_AC = "performance";
    CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
  };
};
```

If you have older Intel CPU with passive intel_pstate then set scheduler to schedutil instead. (and ofc get rid of CPU_SCALING_GOVERNOR_ON_* from tlp config)

```
powerManagement.cpuFreqGovernor = "schedutil";
```

Personally, I've never noticed my battery life being shorter on two laptops running NixOS with this configuration which were running multiple other distros and Windows 10/11 before.
