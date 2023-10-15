From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add recursiveCreateHome
Date: Sun, 15 Oct 2023 06:11:15 +0000
Message-ID: <256989.rc1359784400@nixpkgs.nixlore.dev>
In-Reply-To: <256989.rc1359781107@nixpkgs.nixlore.dev>
References: <256989@nixpkgs.nixlore.dev> <256989.rc1359781107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256989#discussion_r1359784400
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -235,7 +235,10 @@ sub parseUser {
>      # Ensure home directory incl. ownership and permissions.
>      if ($u->{createHome} and !$is_dry) {
>          make_path($u->{home}, { mode => oct($u->{homeMode}) }) if ! -e $u->{home};
> -        chown $u->{uid}, $u->{gid}, $u->{home};
> +        system("chown",

How about the following alternative instead of adding more code to this perl script:
In your own configuration you can add the following line to `systemd.tmpfiles.rules`


```
Z     /your/home 700 youruser yourgroup -           -
```

It will achieve the same thing that this option would do.
systemd-tmpfiles is always run after the activation phase. That means the user is ensured to be present. However I have somehow doubts you always want to run this recursive chown, but maybe only once after some event happened?
I think for your use case of fixing up permissions after creating a disk image,
it might be better to some activation script that would do something like that:

```
if [ ! -f /var/lib/nixos/first-boot ]; then
  chown -R /your/home youruser:yourgroup
  touch /var/lib/nixos/first-boot
fi
```

The other alternative would be to pre-allocate a fixed uid/gid, so that during installation the permissions will be already correct.
