From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: Stopping service has no effect
Date: Sun, 16 May 2021 13:40:15 +0000
Message-ID: <123203.c841818683@nixpkgs.nixlore.dev>
In-Reply-To: <123203@nixpkgs.nixlore.dev>
References: <123203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123203#issuecomment-841818683
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I found the reason: It's the usage of a systemd `.path` for the `privateKeyFile`, which I believe is probably wrong here.

@arianvp already commented on this `.path` unit: https://github.com/NixOS/nixpkgs/pull/60138#commitcomment-33570986

I believe the intent of PR #60138, which added it, was to track the initial creation/existence of the private key file.

However, that's not really what systemd path files are for; they are more more for things like PID files or sockets which shall exist exactly when the associated service is running; see the [docs](https://www.freedesktop.org/software/systemd/man/systemd.path.html):

> When a service unit triggered by a path unit terminates (regardless whether it exited successfully or failed), monitored paths are checked immediately again, **and the service accordingly restarted instantly**.

This means that the `.path` unit of the `privateKeyFile` immediately restarts wireguard upon shutting down.

That's probably not intended.

---

Thus, as a current workaround, the following shuts down wireguard:

```
sudo systemctl stop wireguard-wg0.path
```

---

The `privateKeyFile` is configuration, so like for other services, `restartTriggers` would probably be more appropriate than a `path` unit.
