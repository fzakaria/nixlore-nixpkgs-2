From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: k0s
Date: Sun, 13 Aug 2023 17:58:54 +0000
Message-ID: <247158.c1676424994@nixpkgs.nixlore.dev>
In-Reply-To: <247158@nixpkgs.nixlore.dev>
References: <247158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247158#issuecomment-1676424994
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to try out `k0s` on a spare NixOS system of mine, realized that the imperative installation method is not working because `k0s install` tries to write into `/etc/systemd/system/k0scontroller.service`. 

I got it to start with the following unit configuration injected via my `configuration.nix`:

```nix
  systemd.services.k0scontroller = {
    description = "k0s - Zero Friction Kubernetes";
    documentation = [ "https://docs.k0sproject.io" ];
    path = with pkgs; [
      # It wants to use "modprobe" to load kernel modules
      kmod
      # Using "mount"
      util-linux
    ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];
    startLimitIntervalSec = 5;
    startLimitBurst = 10;
    serviceConfig = {
      RestartSec = 120;
      Delegate = "yes";
      KillMode = "process";
      LimitCORE = "infinity";
      TasksMax = "infinity";
      TimeoutStartSec = 0;
      LimitNOFILE = 999999;
      Restart = "always";
      ExecStart = "/usr/local/bin/k0s controller --config=/etc/k0s/k0s.yaml --data-dir=/var/lib/k0s --single=true";
    };
    unitConfig = {
      ConditionFileIsExecutable = "/usr/local/bin/k0s";
    };
  };
```
