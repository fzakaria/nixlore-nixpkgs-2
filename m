From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd depends on different derivation of systemd
Date: Thu, 01 Oct 2020 10:46:18 +0000
Message-ID: <98094.c702050961@nixpkgs.nixlore.dev>
In-Reply-To: <98094@nixpkgs.nixlore.dev>
References: <98094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98094#issuecomment-702050961
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note:

In the old situation `libudev` and `libsystemd` were packaged in the same package (`udev` is an alias of `systemd` so `udev.lib` is an alias of `systemd.lib`).

Introducing a `systemd.libudev` output would probably not be too hard as it's completely standalone (https://github.com/systemd/systemd/tree/master/src/libudev).     Then at least the things that soley depend on `udev.lib` before don't pull in `systemd` in its entirety.  This will reduce the runtime closure for many packages that only depend on `libudev` 

This change will not require any patching of `systemd` and should be relatively easy to pull off.
