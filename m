From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs: 1.48.0 -> 1.48.4
Date: Sat, 06 Aug 2022 08:49:07 +0000
Message-ID: <185015.c1207176835@nixpkgs.nixlore.dev>
In-Reply-To: <185015@nixpkgs.nixlore.dev>
References: <185015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185015#issuecomment-1207176835
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `virt-tar-in --help` fails because of the wrapper. could you fix this? This is not a regression so it can go in a later PR if you prefer.

I'm not sure that the wrappers are even needed any more. All of the bins are compiled binaries or small shell wrappers, so I guess they don't need the Perl libs, but I don't know if they shell out to qemu.

In case they are still needed: I reckon the `exec -a "$0"` pattern doesn't work when invoking other scripts. How would I get the env vars into those virt-* scripts? some `substituteInPlace` trickery?
