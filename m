From: "negz" <negz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Sat, 09 Jul 2022 22:00:31 +0000
Message-ID: <179582.c1179612760@nixpkgs.nixlore.dev>
In-Reply-To: <179582@nixpkgs.nixlore.dev>
References: <179582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582#issuecomment-1179612760
X-GitHub-Login: negz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@catap Thank you! I copied your changes over per https://github.com/negz/nix/commit/a0d9a599 and now I see `prltimesync` is a child of `prltoolsd`. FWIW I see `prlusmd` running without any errors, but I have no idea what it does.

```console
$ systemctl status prltoolsd.service
● prltoolsd.service - Parallels Tools Service
     Loaded: loaded (/etc/systemd/system/prltoolsd.service; enabled; vendor preset: enabled)
     Active: active (running) since Sat 2022-07-09 14:55:03 PDT; 1min 54s ago
   Main PID: 1725899 (.prltoolsd-wrap)
         IP: 700B in, 980B out
         IO: 2.4M read, 4.0K written
      Tasks: 9 (limit: 19088)
     Memory: 3.9M
        CPU: 420ms
     CGroup: /system.slice/prltoolsd.service
             ├─1725899 /nix/store/lv1qnh1fwd7py5x7qx2nhyawnadphfin-prl-tools-17.1.4-51567/bin/prltoolsd -f
             ├─1725915 ./prltimesync
             └─1725916 ./prlusmd
```

Also FYI I'm running this on an M1 Mac so I can confirm it's all working (at least the non-graphical stuff) on Linux aarch64:

```console
$ uname -a
Linux mael 5.18.7 #1-NixOS SMP Sat Jun 25 13:29:48 UTC 2022 aarch64 GNU/Linux
```
