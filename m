From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry PI 3: occasional ethernet hangs
Date: Sun, 11 Oct 2020 10:22:40 +0000
Message-ID: <94763.c706682559@nixpkgs.nixlore.dev>
In-Reply-To: <94763@nixpkgs.nixlore.dev>
References: <94763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94763#issuecomment-706682559
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following in my configuration, not sure if this is a similar issue:
```nix
  systemd.services.ethKernelPanicFix = rec {
    wantedBy = [ "networking.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = "yes";
    };
    # https://github.com/raspberrypi/linux/issues/2449
    script = ''
      ${pkgs.ethtool}/bin/ethtool -K eth0 tx-tcp-segmentation off tx-tcp6-segmentation off
    '';
  };
```

This might be a relevant upstream bug: https://github.com/raspberrypi/linux/issues/3401
