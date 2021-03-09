From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Tue, 09 Mar 2021 14:29:42 +0000
Message-ID: <110615.c793971458@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-793971458
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I've got my issue resolved... there was a symlink to a non-existent /nix/store/...pipewire3.18 in ~/.config/systemd/user and it was conflicting with the new one. Don't know when or why it got there so I deleted it.

I ran into the same issue with #115492 .
This is pretty weird and an issue that more users may run into when updating. Probably something to consider, that somehow those files seem to have been created on an earlier version.

```
.config/systemd/user:
./pipewire.socket
./default.target.wants
./default.target.wants/pipewire.service
./pipewire.service
./sockets.target.wants
./sockets.target.wants/pipewire.socket
```

```
pipewire.service -> /nix/store/sl82a2fpsyn7ihjp0lp67p7f4k5sp5dh-pipewire-0.3.18/lib/systemd/user/pipewire.service
pipewire.socket -> /nix/store/sl82a2fpsyn7ihjp0lp67p7f4k5sp5dh-pipewire-0.3.18/lib/systemd/user/pipewire.socket
```
