From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth not showing on reboot or shutdown
Date: Mon, 31 Mar 2025 20:44:59 +0000
Message-ID: <191620.c2767357929@nixpkgs.nixlore.dev>
In-Reply-To: <191620@nixpkgs.nixlore.dev>
References: <191620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191620#issuecomment-2767357929
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are multiple issues here. 

~~In my case the reason for plymouth to not show up in shutdown is because the shutdown is too fast. Adding a dummy systemd service that delays shut down made plymouth show up:~~

```
  systemd.services.shutdown-delay = {
    wantedBy = [ "multi-user.target" ];
    before = [ "shutdown.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
      ExecStopPost = "${pkgs.coreutils}/bin/sleep infinity";
      TimeoutStopSec = 20;
    };
  };
```

EDIT: There was actually another issue preventing plymouth from showing on shut down. Fix is also in #395008.

For the issue regarding rootfs not being unmounted on shutdown: #395008.
