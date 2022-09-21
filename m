From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt-6/modules/qtbase: add systemdSupport parameter
Date: Wed, 21 Sep 2022 00:49:11 +0000
Message-ID: <192057.c1253061622@nixpkgs.nixlore.dev>
In-Reply-To: <192057@nixpkgs.nixlore.dev>
References: <192057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192057#issuecomment-1253061622
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should systemd also be removed from buildInputs when systemdSupport is disabled?

Yes thank you; I didn't notice that because I have to ~~`.override { systemd=null; }`~~ Edit:

```
(final: prev: { systemdMinimal = prev.eudev; systemd = prev.eudev; udev = prev.eudev; })
```

due to there being a few packages (like emacs) that still don't respect `systemdSupport`.
