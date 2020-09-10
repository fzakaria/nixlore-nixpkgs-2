From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Thu, 10 Sep 2020 04:49:48 +0000
Message-ID: <97469.c689978914@nixpkgs.nixlore.dev>
In-Reply-To: <97469@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#issuecomment-689978914
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the changelog version 2.3 requires Linux 5.8 or later, so we shouldn't merge it yet IMHO as we use 5.4 as default. Alternatively we could expose this as `thermald_2_3` in our package set.

I think this is a mistake in the README file, thermald will work fine for older kernels, however the adaptive DPTF policy will not be supported:
```
$ uname -a
Linux dibooki 5.4.62 #1-NixOS SMP Thu Sep 3 09:27:11 UTC 2020 x86_64 GNU/Linux
$ systemctl status thermald
● thermald.service - Thermal Daemon Service
     Loaded: loaded (/nix/store/ax4g6pyj1psgp158xvj6qcvllcmdf4pq-unit-thermald.service/thermald.service; enabled; vend>
     Active: active (running) since Thu 2020-09-10 06:46:16 CEST; 26s ago
   Main PID: 1197 (thermald)
         IP: 0B in, 0B out
      Tasks: 2 (limit: 4915)
     Memory: 6.9M
        CPU: 46ms
     CGroup: /system.slice/thermald.service
             └─1197 /nix/store/6l8v8k8al8bdvwnw4wyfrikvriij0h7c-thermald-2.3/sbin/thermald --no-daemon --dbus-enable

Sep 10 06:46:16 dibooki systemd[1]: Started Thermal Daemon Service.
Sep 10 06:46:16 dibooki thermald[1197]: [1599713176][MSG]22 CPUID levels; family:model:stepping 0x6:4e:3 (6:78:3)
Sep 10 06:46:16 dibooki thermald[1197]: [1599713176][MSG]Polling mode is enabled: 4
Sep 10 06:46:16 dibooki thermald[1197]: [1599713176][MSG]sensor id 11 : No temp sysfs for reading raw temp
Sep 10 06:46:16 dibooki thermald[1197]: [1599713176][MSG]sensor id 11 : No temp sysfs for reading raw temp
Sep 10 06:46:16 dibooki thermald[1197]: [1599713176][MSG]sensor id 11 : No temp sysfs for reading raw temp
Sep 10 06:46:16 dibooki thermald[1197]: [1599713176][MSG]Using generated /var/run/thermald/thermal-conf.xml.auto
Sep 10 06:46:16 dibooki thermald[1197]: [1599713176][MSG]Using config file /var/run/thermald/thermal-conf.xml.auto
```

While investigating this, I realized that the adaptive DPTF mode is not enabled by default and requires the new `--adaptive` CLI option. I'll open another PR with the Nixos module change after this is merged.
