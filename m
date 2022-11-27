From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-import-* attempts to load all keys, not just its own
Date: Sun, 27 Nov 2022 00:49:22 +0000
Message-ID: <203083.c1328142678@nixpkgs.nixlore.dev>
In-Reply-To: <203083@nixpkgs.nixlore.dev>
References: <203083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203083#issuecomment-1328142678
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, here's my zfs config.

* `caprica/private` uses `keylocation=prompt` (unlocked at boot)
* `collection1` is unencrypted
* `scratch/private` and `data2/private` have on-disk `keylocations`

```nix
{
  boot.zfs.requestEncryptionCredentials = [ "caprica/private" ];

  fileSystems."/" =
    { device = "caprica/private/root";
      fsType = "zfs";
    };

  fileSystems."/nix" =
    { device = "caprica/private/nix";
      fsType = "zfs";
    };

  fileSystems."/data" =
    { device = "caprica/private/persist";
      fsType = "zfs";
    };

  fileSystems."/media/scratch" =
    { device = "scratch/private";
      fsType = "zfs";
    };

  fileSystems."/media/Collection1" =
    { device = "collection1";
      fsType = "zfs";
    };

  fileSystems."/media/Data2" =
    { device = "data2/private";
      fsType = "zfs";
    };
}
```
