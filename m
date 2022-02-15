From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi Does Not Work
Date: Tue, 15 Feb 2022 22:10:14 +0000
Message-ID: <160145.c1040846784@nixpkgs.nixlore.dev>
In-Reply-To: <160145@nixpkgs.nixlore.dev>
References: <160145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160145#issuecomment-1040846784
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like a problem with your session's D-Bus instance - something I've seen a few years ago, where legacy startup scripts start a D-Bus instance, then systemd's user-session instance also registers as session D-Bus...

Some services are activated via D-Bus, some via systemd's D-Bus…

Are there existing Akonadi processes around?
```
pgrep -U ${USER} -ai akonadi
```

Is there another D-Bus instance around not cooperating with systemd?
```
pgrep -U ${USER} -ai dbus
```
