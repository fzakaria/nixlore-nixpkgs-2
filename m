From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] systemd: 245.6 -> 246
Date: Fri, 07 Aug 2020 18:08:27 +0000
Message-ID: <94354.c670642724@nixpkgs.nixlore.dev>
In-Reply-To: <94354@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354#issuecomment-670642724
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did look a bit at this with @arianvp. `libsystemd-shared.so` contains some code used by many of the systemd binaries. It itself uses `libsystemd.so` (which is in the `lib` output). I think this is fine.

What's not fine (and seems to have changed in [9c5bb2033db0c0927593b929ff760b69295a9f70](https://github.com/systemd/systemd/commit/9c5bb2033db0c0927593b929ff760b69295a9f70)) is that `libsystemd.so` now contains a `get_path` helper function containing references to `ROOTPREFIX` (which points back to ${systemd.out} in our case).

I'm not yet sure on whether these are used (and simply not garbage collected), similar to the [situation on aarch64](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L269).
