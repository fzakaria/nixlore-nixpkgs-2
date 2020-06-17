From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris / wine: takes forever to compile
Date: Wed, 17 Jun 2020 21:15:47 +0000
Message-ID: <90668.c645629128@nixpkgs.nixlore.dev>
In-Reply-To: <90668@nixpkgs.nixlore.dev>
References: <90668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90668#issuecomment-645629128
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I left it to run over night and the update finaly worked. So next time I should run `nix-channel --update` before I `nix-rebuild switch --upgrade`?

`--upgrade` starts by running `nix-channel --update` (as root).  For any channel versions you should get those binaries, except if you hit some where the build failed (as lutris is not channel-critical).  Maybe the problem is somewhere else.  You could check the `*.drv` hash of what you were building &ndash; either it matches what's on Hydra or not (in which case overlay or something has changed it).
