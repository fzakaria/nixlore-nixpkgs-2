From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting `dev.i915.perf_stream_paranoid` via `boot.kernel.sysctl` doesn't persist reboots
Date: Thu, 23 Sep 2021 16:51:22 +0000
Message-ID: <139182.c925986693@nixpkgs.nixlore.dev>
In-Reply-To: <139182@nixpkgs.nixlore.dev>
References: <139182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139182#issuecomment-925986693
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the systemd-sysctl already has a restartTrigger for /etc/sysctl.d/60-nixos.conf

```nix
    systemd.services.systemd-sysctl =
      { wantedBy = [ "multi-user.target" ];
        restartTriggers = [ config.environment.etc."sysctl.d/60-nixos.conf".source ];
      };
```

for me the service gets restarted (monitored with `journalctl -xe -f --unit=systemd-sysctl`) when i change the value of `"vm.swappiness" = 101;`
