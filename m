From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: randomize VM tmp state dir name
Date: Wed, 17 Jun 2020 09:37:58 +0000
Message-ID: <90663.c645267896@nixpkgs.nixlore.dev>
In-Reply-To: <90663@nixpkgs.nixlore.dev>
References: <90663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90663#issuecomment-645267896
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a goal of this state file is to be able to restart a VM (when interactively used). In theory, this should work well, but this is not what I'm observing in practice! So, I always have to remove it.
Another approach could be to remove this file (by default) if it already exists. If a user wants to use it, a flag could be set to not remove it.
This would also avoid the `/tmp` pollution (which is not a real issue I guess).
