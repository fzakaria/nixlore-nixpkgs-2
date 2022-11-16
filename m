From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 18:58:05 +0000
Message-ID: <199599.c1317519559@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317519559
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Cannot open /proc/self/exe: Permission denied` 

> I implemented reading `/proc/self/exe` to get the program name but it actually does not work for setgid binaries: [0c547bb](https://github.com/NixOS/nixpkgs/commit/0c547bbba94637a3eaf9bfe4a55bd3a21eef71ea) They cannot open `/proc/self/exe`.
> Ouch. OK, I am stupid for not understanding this problem (not everyone is allowed to read /proc/self/exe) does indeed happen (without strange configuration, just on Nixpkgs kernels)…

It's actually just a configuration issue on our side. We currently only allow owner and not groups to read, but I got it fixed.
I opened up a new PR here: https://github.com/NixOS/nixpkgs/pull/201536
