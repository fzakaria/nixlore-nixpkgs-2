From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Tue, 08 Jun 2021 10:42:27 +0000
Message-ID: <124308.c856656201@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-856656201
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that the issue is not fixed, but the system API (seem to be X11 here or libc) is not compatible with the package.

Try this for 20.09 until it's available in the channel ([status](https://nixpk.gs/pr-tracker.html?pr=126147)):

`NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/refs/heads/release-20.09.tar.gz nix-shell -p steam --run steam`
