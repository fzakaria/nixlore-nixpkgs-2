From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Wed, 23 Mar 2022 13:37:15 +0000
Message-ID: <165125.c1076385148@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1076385148
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep that worked, thank you!

To anyone else who stumbles across this issue, delete the following files if present:

- `~/.config/systemd/user/pipewire-pulse.service`
- `~/.config/systemd/user/pipewire-pulse.socket`
- `~/.config/systemd/user/default.target.wants/pipewire-pulse.service`
- `~/.config/systemd/user/sockets.target.wants/pipewire-pulse.socket`

Still kind of strange these symlinks are getting created, though. I wonder what's behind that?
