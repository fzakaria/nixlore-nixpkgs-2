From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Sun, 21 Mar 2021 19:53:43 +0000
Message-ID: <117102.c803649520@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-803649520
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-module-updates

##### Reviewed points

- [x] changes are backward compatible

##### Comments

- Tested branch as it currently is, in virtualbox, with xfce installed besides plasma5.
- Tested with a fresh user account:

    1. login with plasma5
    2. execute `kwriteconfig5 --file startkderc --group General --key systemdBoot true`
    3. logout
    4. kill lingering session with `loginctl kill-session` (I don't know why this is needed), so that a fresh session can be initiated
    5. login with plasma5
    
- Amazingly, plasma5 starts without any visible problems.
- The following systemd user service fails to start

  ```
    user2@nixosb:~> systemctl --user status plasma-kcminit-phase1.service
    ● plasma-kcminit-phase1.service
         Loaded: loaded (/nix/store/m0dl46l9zb0axlym5cc23qn0aqx8g0ws-unit-plasma-kcminit-phase1.service/plasma-kcminit-phase1.service; linked-runtime; vendor preset: enabled)
         Active: failed (Result: exit-code) since Sun 2021-03-21 19:51:46 CET; 23min ago
        Process: 5844 ExecStart=/nix/store/2ijmr91zlf2rcggx9bp1q4mcdg6zcm4m-qttools-5.15.2-bin/bin/qdbus org.kde.kcminit /kcminit org.kde.KCMInit.runPhase1 (code=exited, status=2)
       Main PID: 5844 (code=exited, status=2)
            CPU: 50ms

    Mar 21 19:51:45 nixosb systemd[4835]: Started plasma-kcminit-phase1.service.
    Mar 21 19:51:45 nixosb qdbus[5844]: Service 'org.kde.kcminit' does not exist.
    Mar 21 19:51:46 nixosb systemd[4835]: plasma-kcminit-phase1.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
    Mar 21 19:51:46 nixosb systemd[4835]: plasma-kcminit-phase1.service: Failed with result 'exit-code'.
  ```

  Before switching to `systemdBoot`, this service didn't even try to start.
