From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Sun, 18 Sep 2022 14:34:42 +0000
Message-ID: <119244.c1250321791@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-1250321791
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everybody keeps reinventing the wheel, and nobody's helping each other solve this simple problem. I suck at writing Nix and Systemd units, but here's my solution that will hopefully help others.

A Hacked Systemd Unit to Enable Zswap. It's not pretty, but it works for me. I welcome improvements.

    systemd.services.zswap = {
      description = "Enable ZSwap, set to LZ4 and Z3FOLD";
      enable = true;
      wantedBy = [ "basic.target" ];
      path = [ pkgs.bash ];
      serviceConfig = {
        ExecStart = ''${pkgs.bash}/bin/bash -c 'cd /sys/module/zswap/parameters&& \
        echo 1 > enabled&& \
        echo 20 > max_pool_percent&& \
        echo lz4 > compressor&& \
        echo z3fold > zpool'
        '';
      Type = "simple";
      };
    };

You can verify it works by running this

    grep -R . /sys/module/zswap/parameters/
