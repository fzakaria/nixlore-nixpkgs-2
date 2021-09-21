From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt hooks run without bash context
Date: Tue, 21 Sep 2021 12:18:12 +0000
Message-ID: <98448.c923928443@nixpkgs.nixlore.dev>
In-Reply-To: <98448@nixpkgs.nixlore.dev>
References: <98448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98448#issuecomment-923928443
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cole-h, I didn't realise modprobe would also be unavailable to my hooks.
I've now gotten them working with the following mod from your linked nix files.
Super awesome, since I've been trying to get this working for over a year.

```
  systemd.services.libvirtd = {
    path = let
      env = pkgs.buildEnv {
        name = "qemu-hook-env";
        paths = with pkgs; [
          bash
          libvirt
          kmod
          systemd
        ];
      };
    in [ env ];
  };
```
