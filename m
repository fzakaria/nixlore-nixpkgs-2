From: "negz" <negz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Sat, 09 Jul 2022 04:59:00 +0000
Message-ID: <179582.c1179480023@nixpkgs.nixlore.dev>
In-Reply-To: <179582@nixpkgs.nixlore.dev>
References: <179582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582#issuecomment-1179480023
X-GitHub-Login: negz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've been running this for a week per https://github.com/negz/nix/blob/be24cbb/hosts/mael/hardware-configuration.nix#L7.

The only issue I've noticed so far is that `prltimesync` isn't running - I notice if I start a Fedora VM that it's a child of `prltoolsd` along with a few other things. On my system `prltoolsd` has no children:

```
$ pstree 1460373
--= 1460373 root /nix/store/zbw072dym5mlnjg26zz1xk4cxsm6dr7g-prl-tools-17.1.4-51567/bin/prltoolsd -f

$ systemctl status prltoolsd.service
● prltoolsd.service - Parallels Tools Service
     Loaded: loaded (/etc/systemd/system/prltoolsd.service; enabled; vendor preset: enabled)
     Active: active (running) since Fri 2022-07-08 21:20:25 PDT; 1min 19s ago
   Main PID: 1460373 (prltoolsd)
         IP: 0B in, 0B out
         IO: 0B read, 4.0K written
      Tasks: 4 (limit: 19088)
     Memory: 392.0K
        CPU: 205ms
     CGroup: /system.slice/prltoolsd.service
             └─1460373 /nix/store/zbw072dym5mlnjg26zz1xk4cxsm6dr7g-prl-tools-17.1.4-51567/bin/prltoolsd -f

Jul 08 21:20:25 mael systemd[1]: Started Parallels Tools Service.
```

Also worth noting that I'm running without a graphical session so I'm not using/testing anything wanted by `wantedBy = [ "graphical-session.target" ];`.
