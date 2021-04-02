From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Fri, 02 Apr 2021 07:42:21 +0000
Message-ID: <118294.c812393313@nixpkgs.nixlore.dev>
In-Reply-To: <118294@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#issuecomment-812393313
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qzle thanks for taking care of this!
With all the suggested changes my config looks like this:
```nix
  services.greetd = {
    enable = true;
    restart = false;
    settings = {
      default_session = {
        command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd ${swayRun}";
        user = "greeter";
      };
      initial_session = {
        command = "${swayRun}";
        user = "ymatsiuk";
      };
    };
  };
```
and works perfectly as I would expect it to.
