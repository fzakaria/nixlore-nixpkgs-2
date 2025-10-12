From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 12 Oct 2025 16:49:25 +0000
Message-ID: <216245.c3394900334@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3394900334
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security.pam.services.login.fprintAuth = false;
could be implemented like for fprintAuth or you can do it with your own configuration like:
--- wait, are you sure you can login with it? on my system it does not that because i didnt created rules for it in pam... thats my current pam config:

```nixos
  security.pam.services = {
    #disable first login per fingerprint
    login.fprintAuth = false;
    sudo = {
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

          # fprintd not needed, gets added by fprintd
#          pam-fprintd = {
#            enable = true;
#            control = "sufficient";
#            modulePath = "${pkgs.fprintd-tod}/lib/security/pam_fprintd.so";
#            order = config.security.pam.services.su.rules.auth.unix.order - 100;
#          };

          pam-howdy = {
            enable = true;
            control = "sufficient";
            modulePath = "${pkgs.howdypkgs.howdy}/lib/security/pam_howdy.so";
            order = config.security.pam.services.su.rules.auth.unix.order - 110;
          };
        };
      };
    };

    kde-fingerprint = {
      enable = false;
    };

    kde = {
      fprintAuth = false;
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

          # fprintd manually disabled to be abel to tinker with order
          pam-fprintd = {
            enable = true;
            control = "sufficient";
            modulePath = "${pkgs.fprintd-tod}/lib/security/pam_fprintd.so";
            order = config.security.pam.services.su.rules.auth.unix.order - 100;
          };

          pam-howdy = {
            enable = true;
            control = "sufficient";
            modulePath = "${pkgs.howdypkgs.howdy}/lib/security/pam_howdy.so";
            order = config.security.pam.services.su.rules.auth.unix.order - 110;
          };
        };
      };
    };
  };

```
