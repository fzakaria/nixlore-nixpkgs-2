From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Tue, 26 Jan 2021 19:17:51 +0000
Message-ID: <106988.c767768379@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-767768379
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found error in guest-agent:
```
● qemu-guest-agent.service - Run the QEMU Guest Agent
     Loaded: loaded (/nix/store/c7k7nr3r09qysbr5ay1q9n5s0rwgyjdz-unit-qemu-guest-agent.service/qemu-guest-agent.service; linked; vendor preset: enabled)
     Active: failed (Result: start-limit-hit) since Tue 2021-01-26 22:10:24 MSK; 30s ago
    Process: 1472 ExecStart=/nix/store/ynz6rzp22kp8wqba084x0vjhdzprghr2-qemu-5.2.0-ga/bin/qemu-ga (code=exited, status=0/SUCCESS)
   Main PID: 1472 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
        CPU: 7ms

янв 26 22:10:24 tech systemd[1]: qemu-guest-agent.service: Succeeded.
янв 26 22:10:24 tech qemu-ga[1472]: 1611688224.261403: critical: failed to write persistent state to /nix/store/ynz6rzp22kp8wqba084x0vjhdzprghr2-qemu-5.2.0-ga/bin/../var/run/qga.state: Failed to create file “/nix/store/ynz6rzp22kp8wqba084x0vjhdzprghr2-qemu-5.2.0-ga/bin/../var/run/qga.state.T2SYX0”: No such file or directory
янв 26 22:10:24 tech qemu-ga[1472]: 1611688224.261416: critical: unable to create state file at path /nix/store/ynz6rzp22kp8wqba084x0vjhdzprghr2-qemu-5.2.0-ga/bin/../var/run/qga.state
янв 26 22:10:24 tech qemu-ga[1472]: 1611688224.261420: critical: failed to load persistent state
янв 26 22:10:24 tech qemu-ga[1472]: 1611688224.261424: critical: error initializing guest agent
янв 26 22:10:24 tech systemd[1]: qemu-guest-agent.service: Scheduled restart job, restart counter is at 5.
янв 26 22:10:24 tech systemd[1]: Stopped Run the QEMU Guest Agent.
янв 26 22:10:24 tech systemd[1]: qemu-guest-agent.service: Start request repeated too quickly.
янв 26 22:10:24 tech systemd[1]: qemu-guest-agent.service: Failed with result 'start-limit-hit'.
янв 26 22:10:24 tech systemd[1]: Failed to start Run the QEMU Guest Agent.
```
