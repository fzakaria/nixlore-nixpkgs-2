From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Tue, 25 May 2021 18:21:30 +0000
Message-ID: <124215.c848106717@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-848106717
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a `./configure: /bin/sh: bad interpreter: No such file or directory` even when running with `--option extra-sandbox-paths ...` for different derivations (currently lucidatypewriter)

This has never worked, you need to do `patchShebangs configure`, or if the command is embedded, you would need to do a `substituteInPlace`
