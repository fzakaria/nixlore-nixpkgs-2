From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user configuration broken after system update, makes session fail
Date: Thu, 28 May 2026 19:21:02 +0000
Message-ID: <114140.c4567452067@nixpkgs.nixlore.dev>
In-Reply-To: <114140@nixpkgs.nixlore.dev>
References: <114140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114140#issuecomment-4567452067
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, the answer is to not use imperative commands to point at changeable symlinks, but rather actually use your config to manage these things.

I think we should be able to point to how to do this, if it's even possible.

> The underlying problem is that there's currently no declarative concept of per-user-enabled units in nixpkgs (only for packages).

Is this still the case?

For now I've hacked around this by overwriting the links:

```
~/.config/systemd/user/syncthing.service -> /etc/systemd/user/syncthing.service
~/.config/systemd/user/default.target.wants/syncthing.service -> /etc/systemd/user/syncthing.service
```
