From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.6-0 -> 1.2.7-0
Date: Tue, 14 Dec 2021 01:57:09 +0000
Message-ID: <149497.c993082609@nixpkgs.nixlore.dev>
In-Reply-To: <149497@nixpkgs.nixlore.dev>
References: <149497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149497#issuecomment-993082609
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~There also seems to be a problem with `nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix` as with the following configuration~~:

```nix
  hardware.sane = {
    enable = true;
    brscan5 = {
      enable = true;

      netDevices = {
        livingRoom = { model = "MFC-7895DW"; nodename = "BRW0080927AFBCE"; };
      };
    };
  };
```

which uses a valid brscan5 model, I end up with an empty cfg file:

```bash
$ cat /etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg

```

UPDATE: Not an issue. See below build of the whole system from this branch.
