From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 20:10:46 +0000
Message-ID: <136039.c939545200@nixpkgs.nixlore.dev>
In-Reply-To: <136039@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#issuecomment-939545200
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this in my flake config, and it looks like it is working! I'm able to access prowlarr just fine on my LAN, and I can add indexers without errors.

The systemd user and state directory changes are working too:

```
$ ls -lah /var/lib/prowlarr
lrwxrwxrwx 1 root root 16 Oct 10 13:01 /var/lib/prowlarr -> private/prowlarr
```

```
$ sudo ls -lah /var/lib/prowlarr/
total 45K
drwxr-xr-x 4 prowlarr prowlarr   10 Oct 10 13:04 .
drwx------ 3 root     root        3 Oct 10 13:01 ..
drwxr-xr-x 3 prowlarr prowlarr    3 Aug 28 09:20 .config
-rw-r--r-- 1 prowlarr prowlarr  458 Oct 10 13:04 config.xml
drwxr-xr-x 2 prowlarr prowlarr    3 Oct 10 13:01 logs
-rw-r--r-- 1 prowlarr prowlarr  32K Oct 10 13:04 logs.db
-rw-r--r-- 1 prowlarr prowlarr 144K Oct 10 13:04 prowlarr.db
-rw-r--r-- 1 prowlarr prowlarr  32K Oct 10 13:04 prowlarr.db-shm
-rw-r--r-- 1 prowlarr prowlarr    0 Oct 10 13:04 prowlarr.db-wal
-rw-r--r-- 1 prowlarr prowlarr    7 Oct 10 13:01 prowlarr.pid
```

```
$ id prowlarr
uid=61654(prowlarr) gid=61654(prowlarr) groups=61654(prowlarr)
```

Thanks for the tip about `DynamicUser` and `StateDirectory`. Those are both really neat systemd features I had no idea existed. This was a really good read on the topic: http://0pointer.net/blog/dynamic-users-with-systemd.html

Ready for another review @mweinelt!
