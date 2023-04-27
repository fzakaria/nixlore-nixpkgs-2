From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd randomly starting oneshot timer services when activating
Date: Thu, 27 Apr 2023 13:41:49 +0000
Message-ID: <228528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228528
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

So... this is an odd bug, to say the least.

When activating a configuration, systemd will start a oneshot service that has `startAt` set:

```nix
systemd.services.x = {
  serviceConfig = {
    Type = "oneshot";
    ExecStart = "...";
  };

  startAt = "daily";
};
```

Notably, the service is not changed in the configuration where it's started, as it's not switch-to-configuration doing the change (if it was, it'd log it). Additionally, it's the *service* being started, the timer isn't triggering it at all according to `systemctl status x.timer`.

systemd's debug logs only show the service being started, and nothing else of value with regards to *why*.

This has happened across systemd versions, and I first noticed it back in August of last year.

@dasJ has noticed the same thing, but is also very unsure as to why this is happening.

I'm opening this issue to signal that this is a thing, and will hopefully find more information at some point. Any help is appreciated.

### Steps to reproduce

1. Make a oneshot service with `startAt`
2. Switch configurations a bunch

cc @NixOS/systemd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228528
