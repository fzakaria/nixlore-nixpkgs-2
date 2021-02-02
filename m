From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 20:28:33 +0000
Message-ID: <100655.c771958822@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771958822
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa DRI modules (the ones in `${libdir}/dri`) are not meant to appear in the `ld.so.cache`. The `ld.so.cache` is only meant to list the directories that are in the global library search path. `${libdir}` is in the global library search path, but its subdirectories are not. If in doubt, please compare with a mostly-FHS system, like Debian or (perhaps somewhat recursively) the Steam Linux Runtime.

The directories on the global library search path in a FHS-ish system are things like `/usr/lib`, `/usr/lib32`, `/usr/lib64`, or (on a Debian-derived "multiarch" system like the Steam Linux Runtime) `/usr/lib/*-linux-gnu`.

pressure-vessel expects to find DRI modules according to the same environment variable Mesa uses (I think it's `LIBGL_DRIVERS_PATH`?) if set; or if that is not set (it normally isn't), it searches as described in https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-764617430.
