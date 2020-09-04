From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Fri, 04 Sep 2020 12:29:49 +0000
Message-ID: <97051.c687113122@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687113122
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore my ramblings. I thought it was because of udev linking to libsystemd dynamically.


For an initial effort; I wouldn't do too much fancy things; and just keep libudev statically linked to `libsystemd`. Though I admit it's a bit strange. We could ask upstream why they do this.

If we're building just the `libudev` target; how large is the output size?     Is it significantly smaller than systemd as a whole?  Because of not; then this is basically the same as the current PR no? It will come down to still having systemd in the closure twice.
