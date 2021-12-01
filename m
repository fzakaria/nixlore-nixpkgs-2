From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on google-compute-engine 20190124 => 20200113.0: all binaries are lost
Date: Wed, 01 Dec 2021 14:43:44 +0000
Message-ID: <148127.c983709733@nixpkgs.nixlore.dev>
In-Reply-To: <148127@nixpkgs.nixlore.dev>
References: <148127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148127#issuecomment-983709733
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



```
# systemctl status google-clock-skew-daemon.service|cat
× google-clock-skew-daemon.service - Google Compute Engine Clock Skew Daemon
     Loaded: loaded (/etc/systemd/system/google-clock-skew-daemon.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Wed 2021-12-01 11:48:34 CET; 3h 52min ago
    Process: 1233 ExecStart=/nix/store/7hhfk9vf2wmn6fk9xpmakfvldrkshbaw-python3.9-google-compute-engine-20200113.0/bin/google_clock_skew_daemon (code=exited, status=203/EXEC)
   Main PID: 1233 (code=exited, status=203/EXEC)
         IP: 0B in, 0B out
        CPU: 720us

Dec 01 11:48:34 nixos-gcp systemd[1]: Started Google Compute Engine Clock Skew Daemon.
Dec 01 11:48:34 nixos-gcp systemd[1233]: google-clock-skew-daemon.service: Failed to locate executable /nix/store/7hhfk9vf2wmn6fk9xpmakfvldrkshbaw-python3.9-google-compute-engine-20200113.0/bin/google_clock_skew_daemon: No such file or directory
Dec 01 11:48:34 nixos-gcp systemd[1233]: google-clock-skew-daemon.service: Failed at step EXEC spawning /nix/store/7hhfk9vf2wmn6fk9xpmakfvldrkshbaw-python3.9-google-compute-engine-20200113.0/bin/google_clock_skew_daemon: No such file or directory
Dec 01 11:48:34 nixos-gcp systemd[1]: google-clock-skew-daemon.service: Main process exited, code=exited, status=203/EXEC
Dec 01 11:48:34 nixos-gcp systemd[1]: google-clock-skew-daemon.service: Failed with result 'exit-code'.
```

And `/nix/store/7hhfk9vf2wmn6fk9xpmakfvldrkshbaw-python3.9-google-compute-engine-20200113.0` is indeed installed, but is missing the `bin` directory.
