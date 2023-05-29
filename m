From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid: unable to destroy snapshots
Date: Mon, 29 May 2023 21:08:51 +0000
Message-ID: <216614.c1567519369@nixpkgs.nixlore.dev>
In-Reply-To: <216614@nixpkgs.nixlore.dev>
References: <216614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216614#issuecomment-1567519369
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Via trial and error, I seem to have figured out the minimum permissions that were missing, at least in my case:

```nix
{ options, ...}:
{
  services.syncoid = {
    enable = true;
    commands.depot_bpool = {
      source = "spool/depot";
      target = "bpool/depot";
      recursive = true;
      sendOptions = "w";
    };

    # HERE
    localSourceAllow = options.services.syncoid.localSourceAllow.default ++ [
      "mount"
    ];
    localTargetAllow = options.services.syncoid.localTargetAllow.default ++ [
      "destroy"
    ];
  };
}
```

The `destroy` permission seems to be necessary on the target, as sanoid seems to always leave just one "marker" snapshot on both sides:

```
# zfs list -t all | grep syncoid
bpool/depot@syncoid_calor_2023-05-29:21:05:09-GMT00:00     0B      -      890G  -
spool/depot@syncoid_calor_2023-05-29:21:05:09-GMT00:00     0B      -      890G  -
```

`mount` on the source also has something to do with managing snapshots (as [also mentioned here](https://zfs-discuss.opensolaris.narkive.com/GuN3T2n9/zfs-allow-destroy-and-rmdir-to-remove-snapshot)).
