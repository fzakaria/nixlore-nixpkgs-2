From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 26 Jul 2020 06:51:32 +0000
Message-ID: <92936.c663945143@nixpkgs.nixlore.dev>
In-Reply-To: <92936@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#issuecomment-663945143
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problematic platform is i686.  I expect it would be OK not to build on unusual platforms **unless** it made default NixOS depend on the package.

I checked it's not fixed by #93850.  You can test on x86_64 by building `pkgsi686Linux.yubikey-agent`.  [Example failure on Hydra](https://hydra.nixos.org/build/124329863).  Almost all i686 NixOS tests are broken now, EDIT: and nixos-unstable channel is blocked by it as well.
