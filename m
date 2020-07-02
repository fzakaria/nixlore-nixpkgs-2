From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ZFS: Ask for stage 2 encryption passwords using systemd-ask-password
Date: Thu, 02 Jul 2020 17:19:57 +0000
Message-ID: <91344.rc449163689@nixpkgs.nixlore.dev>
In-Reply-To: <91344.patch.e2f1594695c3@nixpkgs.nixlore.dev>
References: <91344@nixpkgs.nixlore.dev> <91344.patch.e2f1594695c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91344#discussion_r449163689
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -515,7 +519,20 @@ in
>                done
>                poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
>                if poolImported "${pool}"; then
> -                ${optionalString cfgZfs.requestEncryptionCredentials "\"${packages.zfsUser}/sbin/zfs\" load-key -r \"${pool}\""}
> +                ${optionalString cfgZfs.requestEncryptionCredentials ''
> +                  ${packages.zfsUser}/sbin/zfs list -rHo name,keylocation ${pool} | while read ds kl; do

This read isn't safe for all valid dataset names, but the fix is easy:

```suggestion
                  ${packages.zfsUser}/sbin/zfs list -rHo name,keylocation ${pool} | while IFS=$'\t' read ds kl; do
```

```
[grahamc@Petunia:~]$ zfs list -rHo name,keylocation tank/local/junk
tank/local/junk	none
tank/local/junk/foo bar	none
tank/local/junk/foo: ...b-a_r	none
tank/local/junk/foo: ...bar	none
```

The original behavior of this script would stop reading at the ` `:
```
[grahamc@Petunia:~]$ ./keyloc.sh
load-key tank/local/junk/foo
load-key tank/local/junk/foo:
load-key tank/local/junk/foo:
```

but with the IFS:

```
zfs list -rHo name,keylocation tank/local/junk | while IFS=$'\t' read ds kl; do
    echo "$ds"
    echo "$kl"
done
```

produces:

```
tank/local/junk
none
tank/local/junk/foo bar
none
tank/local/junk/foo: ...b-a_r
none
tank/local/junk/foo: ...bar
none
```

ref: https://github.com/openzfs/zfs/blob/master/module/zcommon/zfs_namecheck.c#L57-L64
ref: https://github.com/openzfs/zfs/blob/master/module/zcommon/zfs_namecheck.c#L166-L294
