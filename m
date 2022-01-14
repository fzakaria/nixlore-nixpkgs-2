From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DPDK building fails on arm64
Date: Fri, 14 Jan 2022 02:15:02 +0000
Message-ID: <154492.c1012686582@nixpkgs.nixlore.dev>
In-Reply-To: <154492@nixpkgs.nixlore.dev>
References: <154492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154492#issuecomment-1012686582
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the kind of things that **should not be detected from the machine it's running on**. Otherwise the build is different depending on what machine runs it!

So adding access to the path in the sandbox *is not the solution*.

Though I don't have a solution for this.

It looks like this would be mainly used to optimize the binaries for a specific microarchitecture:

 - https://github.com/DPDK/dpdk/blob/6f716880ee53ac1e50c9c75dc749886e3257bb8f/config/arm/meson.build#L58-L66

Packages in Nixpkgs *must be generic* for the platform.

I am not adept at meson, but it looks like there's a way to select a generic "soc":

 - https://github.com/DPDK/dpdk/blob/6f716880ee53ac1e50c9c75dc749886e3257bb8f/config/arm/meson.build#L373-L414

I suspect it would be by adding `-Dplatform=generic`:

 - https://github.com/DPDK/dpdk/blob/6f716880ee53ac1e50c9c75dc749886e3257bb8f/config/arm/meson.build#L504-L506
