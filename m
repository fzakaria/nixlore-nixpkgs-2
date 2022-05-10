From: "alevy" <alevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge the self-deploy and auto-upgrade modules
Date: Tue, 10 May 2022 12:26:11 +0000
Message-ID: <158627.c1122323512@nixpkgs.nixlore.dev>
In-Reply-To: <158627@nixpkgs.nixlore.dev>
References: <158627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158627#issuecomment-1122323512
X-GitHub-Login: alevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, on our cluster we have been using a similar functionality to what #120940 provides using just `autoUpgrade` and a simple import to fetch a configuration from git:

```nix
let
  machines = import (builtins.fetchTarball https://github.com/princeton-sns/cluster/archive/main.tar.gz);
in {
  nix.extraOptions = "tarball-ttl = 0";
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      machines.sns29
    ];

  system.autoUpgrade = {
    enable = true;
    dates = "hourly";
  };

  # Garbage collect nix store weekly
  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    # Also collect garbage if disk has less than 100MB free
    extraOptions = ''
      min-free = ${toString (100 * 1024 * 1024)}
      max-free = ${toString (2 * 1024 * 1024 * 1024)}
    '';
  };
}
```

It seems, in _spirit_, very close. I wasn't able to totally understand what #120940 provides that's better than this (and I would love to because we would probably use the better version over my hack-job!)
