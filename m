From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer/cd-dvd/iso-image: avoid leaking build timestamps on non-x86
Date: Tue, 04 Jan 2022 23:39:06 +0000
Message-ID: <153409.c1005254528@nixpkgs.nixlore.dev>
In-Reply-To: <153409@nixpkgs.nixlore.dev>
References: <153409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153409#issuecomment-1005254528
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out how the [Guix folks solved](https://github.com/ryanprior/guix/commit/833480cc1fa934b64a192fe7b2401491d4f169df) the underlying problem and added an option to the `xorriso` invocation to force all timestamps to one second after the epoch. This should prevent this problem from recurring in the future.

I am keeping the rearrangement of the files as it makes sense and will save a bit of space.
