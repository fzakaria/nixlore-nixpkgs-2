From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix-daemon: fix sandbox-paths option"
Date: Fri, 28 May 2021 12:35:28 +0000
Message-ID: <124237.c850387427@nixpkgs.nixlore.dev>
In-Reply-To: <124237@nixpkgs.nixlore.dev>
References: <124237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124237#issuecomment-850387427
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly. I wonder if Nixpkgs will ever get rid of these impurities, but I've heard some of them are buried in `glibc`, e.g. `/bin/sh` reference in `system()` function that uses a shell - as bash depends on glibc, having `system()` inside glibc would make it depend on bash, resulting in a circular dependency that could only be resolved by building glibc twice, first time without the system() function (is that even possible?!).

`/usr/bin/env` on the other hand is not part of the sandbox, it's just a convenient shortcut so most shell scripts would continue to work if relevant dependencies (bash, python, ruby etc.) are installed in the `$PATH`.
