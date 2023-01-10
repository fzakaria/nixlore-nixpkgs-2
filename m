From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Tue, 10 Jan 2023 23:22:58 +0000
Message-ID: <201780.r1243106032@nixpkgs.nixlore.dev>
In-Reply-To: <201780@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#pullrequestreview-1243106032
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am using the current state since your push in my flake for two nextcloud instances.
It works fine so tar for me.

One small downside, which i was not yet to tackle down (and likely should not be part of this PR) is, that the boot up is sometimes failing as we run setup on every service start (i understand why we are doing it and like it), sometimes it seems that redis is not yet ready.

In that case its basically failing with
```
Jan 06 01:59:12 tank systemd[1]: Starting Push daemon for Nextcloud clients...
Jan 06 01:59:17 tank nextcloud-notify_push-post-start[4071]: ✓ redis is configured
Jan 06 01:59:17 tank nextcloud-notify_push-post-start[4071]: 🗴 push server is not receiving redis messages (received 234455102, got 0)
Jan 06 01:59:17 tank systemd[1]: nextcloud-notify_push.service: Control process exited, code=exited, status=1/FAILURE
Jan 06 01:59:17 tank systemd[1]: nextcloud-notify_push.service: Failed with result 'exit-code'.
Jan 06 01:59:17 tank systemd[1]: Failed to start Push daemon for Nextcloud clients.
Jan 06 01:59:17 tank systemd[1]: nextcloud-notify_push.service: Consumed 418ms CPU time, received 62.9K IP traffic, sent 12.9K IP traffic.
```

When i instantly do a service restart, its starting up fine.

I did add the redis cache as a boot requirement

```nix
systemd.services.nextcloud-notify_push.after = [ "redis-nextcloud.service" ];
```
That seems to have lowered the amount of failing starts.
To mitigate that i also added a restart rule (possibly that could be added in the PR even when its just a hacky workaround)
```nix
systemd.services.nextcloud-notify_push.serviceConfig = { Restart = "on-failure"; RestartSec = "5s"; };
```

That results in having a working service after every boot, even  when its failing from time to time on the first try.

Not sure if that can be covered in that module (except that we may add a restart rule), as the setup for redis is up to the user anyways at the moment. So i approve the current state.

Reviewed-by: Shawn8901 <Shawn8901@users.noreply.github.com>
