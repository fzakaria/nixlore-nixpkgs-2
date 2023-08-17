From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add to invidious service a system user and group
Date: Thu, 17 Aug 2023 03:02:26 +0000
Message-ID: <249611.r1581687642@nixpkgs.nixlore.dev>
In-Reply-To: <249611@nixpkgs.nixlore.dev>
References: <249611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249611#pullrequestreview-1581687642
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

invidious uses [`DynamicUser`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=), where the service user is ephemeral:

> If set, a UNIX user and group pair is allocated dynamically when the unit is started, and released as soon as it is stopped. The user and group will not be added to `/etc/passwd` or `/etc/group`, but are managed transiently during runtime.

[This note](https://github.com/NixOS/nixpkgs/blob/d35df28f65208764f6f94ba330c98615d95b934c/nixos/modules/misc/ids.nix#L4-L10) indicates that nixpkgs prefers using `DynamicUser` where feasible. You mentioned `transmission`, and you'll find that it has a static uid+gid and the service definition does not configure `DynamicUser`.

You can solve your problem locally by simply configuring an `invidious` user and group in your system:

> If a statically allocated user or group of the configured name already exists, it is used and no dynamic user/group is allocated.
