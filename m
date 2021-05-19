From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2 blkdeactivate shell script has incorrect hardcoded paths
Date: Wed, 19 May 2021 18:06:44 +0000
Message-ID: <123639.c844344477@nixpkgs.nixlore.dev>
In-Reply-To: <123639@nixpkgs.nixlore.dev>
References: <123639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123639#issuecomment-844344477
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should already find `lvm`, since that's the same store path and it tries to find it in "`@SBINDIR@`".

The problem with just adding `/run/current-system/sw/bin` into the search path is that that's impure. It relies on how NixOS works and while `util-linux` and `coreutils` are most likely in there (on NixOS), they're not guaranteed to be.
