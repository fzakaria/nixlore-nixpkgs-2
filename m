From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix error output
Date: Wed, 26 Jan 2022 16:17:36 +0000
Message-ID: <155054.c1022358725@nixpkgs.nixlore.dev>
In-Reply-To: <155054@nixpkgs.nixlore.dev>
References: <155054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155054#issuecomment-1022358725
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes got it, indeed a plain `'None'` is not very meaningful, and also the error printed is actually the generation number, which doesn't really help debugging to say the least :sweat_smile:

What should we do now, revert this commit and merge #156798 (after review of course), or just merge #156798 on top of it after resolving the single-line conflict? Or maybe extract d6354030fa3542a6d604c3206b731f666be36485 from #156798 into another PR to more easily backport this single commit to 21.11 (no clue how and when to backport changes)?
