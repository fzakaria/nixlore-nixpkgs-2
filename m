From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: photoprism: thinks assests location is read-only filesystem
Date: Sat, 25 Feb 2023 10:17:24 +0000
Message-ID: <218061.c1445048117@nixpkgs.nixlore.dev>
In-Reply-To: <218061@nixpkgs.nixlore.dev>
References: <218061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218061#issuecomment-1445048117
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose you're always free to mount whatever you want to `/var/lib/photoprism` be it a btrfs subvolume or a bind mount or something similar.

I do not want to have extra datasets because that means I need one more dataset to setup in the backup job. So I figured out that it sets up `/var/lib/photoprims` as symlink to `/var/lib/private/photoprism`. Using your idea to mount whatever I tried now bind mount:

```
  fileSystems."/var/lib/private/photoprism" =
    { device = "/data/photoprism";
      options = [ "bind" ];
    };
```

That works. However it would still be nice to use the `storagePath` option as that is given in the module.
