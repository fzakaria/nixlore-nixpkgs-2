From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units don't have an [Install] section
Date: Thu, 07 Jan 2021 15:07:07 +0000
Message-ID: <108643.c756172827@nixpkgs.nixlore.dev>
In-Reply-To: <108643@nixpkgs.nixlore.dev>
References: <108643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108643#issuecomment-756172827
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system-wide:

system units created by NixOS usually don't have `[Install]` sections, as that'd only tell systemd where it'd put a symlink if you decide to `systemctl enable` it. In NixOS, we look at the `wantedBy` attribute and set up the symlinks by ourselves.

The systemd *user* services provided in nixpkgs are a bit more complicated - we don't have a good concept for per-user systemd-enabled services inside Nixpkgs - that's partially covered by home-manager. Some per-user units are also enabled for all users (like the pulseaudio one).

I'd propose looking at how it's done there.
