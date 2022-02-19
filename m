From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update rtl88x2bu driver repository
Date: Sat, 19 Feb 2022 09:52:38 +0000
Message-ID: <147053.c1045980340@nixpkgs.nixlore.dev>
In-Reply-To: <147053@nixpkgs.nixlore.dev>
References: <147053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147053#issuecomment-1045980340
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was considering a PR to switch to RinCat's repo on the grounds that it supports more hardware. So I've been testing it for a couple of weeks now.

However, I see now that morrownr's repo recently expanded HW support. And I agree with @WolfangAukang that the probability of regressions is lower if we maintain continuity and stick to the same upstream. To wit, I'm now testing with the following overlay:
```
  nixpkgs.overlays = [
    (self: super: {
      linuxPackages = super.linuxPackages.extend (lpself: lpsuper: {
        rtl88x2bu = super.linuxPackages.rtl88x2bu.overrideAttrs (oldAttrs: {
          src = pkgs.fetchFromGitHub {
            owner = "exzombie";
            repo = "88x2bu-20210702";
            rev = "3b1e6666aefbd1ffa4ca688a3015fd610ee6455e";
            sha256 = "sha256-SOktR9e0EjvTWefCFpb1ox5k5hy7n35bFdr4S20ZFco=";
          };
        });
      });
    })
  ];
```

It points to my personal repo where I added a USB ID for my particular adaptor. I plan to merge that upstream after testing.

@Prillan As I understand it, these USB adapters are only good for casual use anyway, so I don't think it makes sense to test more than that. What I do is:
- use the adaptor with my home wifi network
- suspend the computer every day to ensure the adaptor wakes up properly
- test with iperf occasionally (using another machine with a wired interface as the iperf server) to check the bandwidth as I've had bad experiences with other rtl adaptors in the past becoming flaky after a while
- I would also test with NetworkManager in coffee shops and such to see if network switching works well, but I can't because I use this adapter with my desktop machine.
