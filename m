From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: atomically create state directories with appropriate mode
Date: Mon, 03 May 2021 09:06:46 +0000
Message-ID: <121427.c831128591@nixpkgs.nixlore.dev>
In-Reply-To: <121427@nixpkgs.nixlore.dev>
References: <121427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121427#issuecomment-831128591
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur, we can still go forward with this PR, because besides less lines there is one more thing install does. It ensures 0700 on existing `${stateDir}/var` directories, since there is no `chmod` at the end, just the `mkdir -m`. It does not help with the other two dirs, because they get deleted first, but it still is shorter.

I am just strictly against copying them into `/tmp`. The module does a good job at only storing the keys at expected locations. Users do not expect this to happen and we cannot make any assertions about `/tmp`. It could be a ramdisk (vulnerable to RAM readout attacks), could be a container and be stored on a network drive or on the host machine or whatever.
