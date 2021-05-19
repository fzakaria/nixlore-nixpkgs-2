From: "lonetech" <lonetech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2 blkdeactivate shell script has incorrect hardcoded paths
Date: Wed, 19 May 2021 21:28:22 +0000
Message-ID: <123639.c844487072@nixpkgs.nixlore.dev>
In-Reply-To: <123639@nixpkgs.nixlore.dev>
References: <123639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123639#issuecomment-844487072
X-GitHub-Login: lonetech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear to me where the loop comes from. It seems to me `lvm2` could depend on `coreutils` and `utillinux` without damage (though if the bloat of pulling in non-minimal packages is too much, one could spin off `blkdeactivate`; Debian has it in the `dmsetup` package, for instance). For the others, I guess it's more complicated and would involve something like a use flag. I didn't find `vdo`, but `multipath-tools` and `mdadm` don't seem to depend on `lvm2`, so they wouldn't loop (at first glance). 

As a side note, I consider it a distinct bug that the script fails to take its failure into account; this would typically be handled by `set -e`. At the moment, it's a tool that doesn't work unless run in an FHS environment, but it appears nothing (except me, planning to make a disk management tool) tried to use it, so perhaps it's not as severe as I first thought.
