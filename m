From: "gunnihinn" <gunnihinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] austin: init at version 3.3.0
Date: Mon, 12 Sep 2022 09:45:46 +0000
Message-ID: <162990.c1243484384@nixpkgs.nixlore.dev>
In-Reply-To: <162990@nixpkgs.nixlore.dev>
References: <162990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162990#issuecomment-1243484384
X-GitHub-Login: gunnihinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to break on my NixOS 21.11 system due to https://github.com/P403n1x87/austin/blob/v3.3.0/test/test_cli.py#L71. More interestingly, it does not seem to break on Ubuntu+Nix. I cannot figure out what causes this difference, could this test be kernel dependent?

My NixOS machine is at home so I can't try this out right now, but I think it's because Ubuntu has `python3` in `PATH` (and that test shells out to `python3` behind the scenes) while NixOS doesn't by default. Maybe this could be fixed by adding Python 3 as a (build? test?) package dependency?
