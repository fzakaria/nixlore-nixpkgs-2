From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Wed, 24 Jun 2020 19:20:56 +0000
Message-ID: <91424.c649017388@nixpkgs.nixlore.dev>
In-Reply-To: <91424@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#issuecomment-649017388
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wild shot into the blue: Try booting into a more recent kernel ;-)

I'm actually on kernel 5.7.4 right now. Maybe that's _too_ new?

> However, the test fails, as `rclone` isn't in `$PATH`:
> ...
> I believe we want to prefix `PATH` with `${rclone}/bin`, like we do with `borg` and `${openssh}/bin`.

Oh yeah, that makes sense, since restic doesn't magically know where rclone is outside of the systemd service. Should I just add `pkgs.rclone` to `environment.systemPackages` in the test server?

EDIT: Booted into a previous generation with kernel 5.6.18 and tests there work fine.
