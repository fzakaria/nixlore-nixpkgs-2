From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd randomly starting oneshot timer services when activating
Date: Sat, 29 Apr 2023 18:22:39 +0000
Message-ID: <228528.c1528844705@nixpkgs.nixlore.dev>
In-Reply-To: <228528@nixpkgs.nixlore.dev>
References: <228528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228528#issuecomment-1528844705
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went spelunking in the logs, and might have found what's up:

```
Apr 26 22:47:49 systemd[1]: inotify event for /etc/localtime
Apr 26 22:47:49 systemd[1]: Timezone has been changed (now: EDT).
Apr 26 22:47:49 systemd[1]: x.timer: Timezone change, recalculating next elapse.
Apr 26 22:47:49 systemd[1]: x.timer: Realtime timer elapses at Thu 2023-04-27 00:00:00 UTC.
Apr 26 22:47:49 systemd[1]: x.timer: Timer elapsed.
```

I didn't change my timezone, though. 🤔
