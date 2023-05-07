From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib: hash triggers after converting them to string in systemd-lib
Date: Sun, 07 May 2023 07:22:54 +0000
Message-ID: <230316.c1537342588@nixpkgs.nixlore.dev>
In-Reply-To: <230316@nixpkgs.nixlore.dev>
References: <230316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230316#issuecomment-1537342588
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The human-readability of `X-Restart-Triggers` is important because if `re*Triggers` are hashed, the source code of a nixos config is the only way to find the meaning of those triggers, which is not convenient.

Keeping `X-Restart-Triggers` valid is necessary.  Before, this is done by users and this PR tries to let the module system do it, which is good in general.  However, the approach this PR chooses also damages the human-readability.

Actually, we can have our cake and eat it: instead of hashing triggers, we can write them into a file in the store and set `X-Restart-Triggers` to the path of that file.  This works because if the content (triggers) of that file changes, the hash part in the file path will also change.
