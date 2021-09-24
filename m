From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 24 Sep 2021 13:59:20 +0000
Message-ID: <102547.c926648320@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-926648320
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very new to nix and haven't studied much but here's my theory regarding what my issue was:

While debugging screen sharing I ran `systemctl --user enable pipewire.service pipewire.socket` or equivalent. That created symlinks the currently installed version of pipewire in the nix store from `~/.config/systemd/user`.

Subsequent system generation upgrades of pipewire and home-manager generation upgrades of clients resulted in:
1. That particular version of pipewire sticking around(!)
2. At some point the clients were incompatible and could not communicate with the old version server.

One thing to learn from this is that in a system such as NixOS where executables will change their paths in the future, systems that have state that refers to those executables are bound to fail. Be careful. To be clear, I'm talking about the symlinks that systemd created. And this can fail in two ways:

1. They would eventually refer to an obsolete executable.
2. They would eventually refer to nothing, after `nix-collect-garbage`.

But a larger conclusion is: don't cut corners. Read the documentation of the systems you're using, especially if you're using NixOS and not e.g. Ubuntu.
