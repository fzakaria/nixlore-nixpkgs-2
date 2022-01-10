From: "michielboekhoff" <michielboekhoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: SoundWire generic machine driver
Date: Mon, 10 Jan 2022 10:34:33 +0000
Message-ID: <154220.c1008738280@nixpkgs.nixlore.dev>
In-Reply-To: <154220@nixpkgs.nixlore.dev>
References: <154220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154220#issuecomment-1008738280
X-GitHub-Login: michielboekhoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is just me, but this patch is causing issues on my local system when using it without `ignoreConfigErrors`:

```
error: builder for '/nix/store/gsr9chjrslzcx6cw2h3wy8qs1dl7c8sb-linux-config-5.10.90.drv' failed with exit code 255;
       last 10 log lines:
       > GOT: make: Leaving directory '/build/linux-5.10.90'
       > warning: unused option: DEBUG_STACKOVERFLOW
       > warning: unused option: EXT4_ENCRYPTION
       > warning: unused option: F2FS_FS_ENCRYPTION
       > warning: unused option: RCU_PERF_TEST
       > error: unused option: SND_SOC_INTEL_SOUNDWIRE_SOF_MACH
       > warning: unused option: XEN_SCRUB_PAGES
       > warning: unused option: XEN_SELFBALLOONING
       > warning: unused option: XEN_STUB
       > warning: unused option: XEN_TMEM
       For full logs, run 'nix log /nix/store/gsr9chjrslzcx6cw2h3wy8qs1dl7c8sb-linux-config-5.10.90.drv'.
```

The error seems to be triggered [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generate-config.pl#L150) because the module is not optional (if I'm reading it right).
