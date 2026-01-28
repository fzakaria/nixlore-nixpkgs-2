From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 28 Jan 2026 01:27:03 +0000
Message-ID: <216245.c3808442794@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3808442794
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heyho, i have a howdy pam behaviour i didnt had before i switched to the nixos-unstable version from your fork.
Im currently trying to disable howdy for the loginscreen, because i see no advance beside it takes longer.
i already created:
```
security.pam.services.login = {
      enable = true;
      rules = {
        auth = {
          # was recommended by the arch wiki to continue to allow passwd auth in UIs.
          pam-unix = {
            enable = true;
            control = "sufficient";
            modulePath = "${pkgs.linux-pam}/lib/security/pam_unix.so";
            settings = {
              "try_first_pass" = true;
              "likeauth" = true;
              "nullok" = true;
            };
            order = config.security.pam.services.su.rules.auth.unix.order - 90;
          };

          pam-howdy = {
            enable = false;
            control = "sufficient";
            modulePath = "${pkgs.howdy}/lib/security/pam_howdy.so";
            order = config.security.pam.services.su.rules.auth.unix.order - 110;
          };
        };
      };
    };
```
but its not turning off. I also had the problem at some point that i was not able to login at all with an pam failure, but im not able to rebuild that error currently... Oh and the autounlock of my kdewallet is also not working anymore :/
edit:
got kdewallet to autounlock again with adding in the same code snippet pam-kwallet with control "optional". But still not able to find out how to deactivate it for my kde sddm login screen. also already tried out to use pam sddm to disable it, and did also not work :/
  security.pam.services.sddm.howdy.enable = false;
