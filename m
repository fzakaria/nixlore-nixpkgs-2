From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Sun, 20 Feb 2022 03:47:59 +0000
Message-ID: <147559.c1046153588@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559#issuecomment-1046153588
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 

### About `DynamicUser=`
Although ["UID/GIDs are recycled after a unit is terminated."](https://www.freedesktop.org/software/systemd/man/systemd.exec.html), ["a service by the same name is likely to always use the same numeric UID"](https://0pointer.net/blog/dynamic-users-with-systemd.html). So if a crash occurs during the service's time, the next run will use and remove the permissions.
You can run multiple times commands like these to test the stability of the dynamic UID/GIDs:
```
# sysctl restart syncoid-backup-mermet.sourcephile.fr-rpool-var-mail.service

# zfs allow losurdo/backup/mermet/var/mail
---- Permissions on losurdo/backup/mermet/var/mail -------------------
Local+Descendent permissions:
        user _du134c26c001915cde change-key,compression,create,destroy,mount,mountpoint,receive,rollback

# id _du134c26c001915cde
uid=63562(_du134c26c001915cde) gid=63562(_du134c26c001915cde) groupes=63562(_du134c26c001915cde)

# while systemctl is-active syncoid-backup-mermet.sourcephile.fr-rpool-var-mail.service; do sleep 1; done

# id _du134c26c001915cde
id: '_du134c26c001915cde': no such user
```

### About N:N dataset mappings
With the current `syncoid.service` it is not possible to reliably send the same dataset to multiple locations because there is a race condition on setting/removing the permissions between services since the same UID/GID are shared by the `syncoid` services. This constraint is removed by using `DynamicUser=` and because the generated services have different names hence different UID/GIDs.
I've added a test showcasing this. Note that it reuses a snapshot taken by `sanoid`: it would not work if `syncoid` were used to take the snapshot, because then there could be a conflict in their name when they're taken the same second.
