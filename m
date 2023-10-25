From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 25 Oct 2023 19:31:49 +0000
Message-ID: <216245.c1779924910@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1779924910
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NovaViper pushed, hope it's working fine now.

Thank you! I updated the system and now I can restart.. but there's a couple of really strange issues I noticed reinstalling and booting up to the laptop this time:
1. These set of issues only seem to occur ONCE on the very first boot after a fresh installation
    - When I first boot up and get to the lockscreen, I can't put the computer to sleep by closing the lid
    - I log in and still can't put the computer to sleep, so I send up pressing the suspend button on KDE
    - It does indeed suspend properly! So I go ahead and wake up the computer by pressing any keyboard button on the laptop.
    - I go ahead and restart it.. but this time it turns off everything like it's going to sleep again, but instead of sleeping it actually restarted! But here's the really odd thing, the power lights and keyboard lights are all off and slow pulsing like the machine is sleeping even though it's not; and I can't toggle on the keyboard lights (but input and everything still works).
    - I log into the computer and then tell it to go to sleep, and it actually sleeps, wake it back up and the lights finally turn back on
2. After restarting the machine for the second time, everything sleeps properly even before I unlock the system , but I notice these errors in the journalctl (I probably should've recorded the journal on the very first boot but I sadly I didn't think of it at the time).
```
❯ journalctl -xe | grep howdy
Oct 25 14:28:04 yoganova sddm-helper[1879]: PAM unable to dlopen(/nix/store/1vaka0ilx6hr02f7iani3mz5y7m3jbin-howdy-unstable-2023-09-14/lib/security/pam_howdy.so}): /nix/store/1vaka0ilx6hr02f7iani3mz5y7m3jbin-howdy-unstable-2023-09-14/lib/security/pam_howdy.so}: cannot open shared object file: No such file or directory
Oct 25 14:28:04 yoganova sddm-helper[1879]: PAM adding faulty module: /nix/store/1vaka0ilx6hr02f7iani3mz5y7m3jbin-howdy-unstable-2023-09-14/lib/security/pam_howdy.so}
Oct 25 14:28:04 yoganova (systemd)[1882]: PAM unable to dlopen(/nix/store/1vaka0ilx6hr02f7iani3mz5y7m3jbin-howdy-unstable-2023-09-14/lib/security/pam_howdy.so}): /nix/store/1vaka0ilx6hr02f7iani3mz5y7m3jbin-howdy-unstable-2023-09-14/lib/security/pam_howdy.so}: cannot open shared object file: No such file or directory
Oct 25 14:28:04 yoganova (systemd)[1882]: PAM adding faulty module: /nix/store/1vaka0ilx6hr02f7iani3mz5y7m3jbin-howdy-unstable-2023-09-14/lib/security/pam_howdy.so}
```

--Edit--
Ah I quickly found where the problematic line is. Left a [review change](https://github.com/NixOS/nixpkgs/pull/216245/files#diff-a978e1441b38e12f4d684ab4f8cf2f1cbf5836629de4d41e30d0d5335adcde2eR698) for it
