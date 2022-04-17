From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: 0.19.0 -> 0.20.1
Date: Sun, 17 Apr 2022 03:33:59 +0000
Message-ID: <168781.c1100795950@nixpkgs.nixlore.dev>
In-Reply-To: <168781@nixpkgs.nixlore.dev>
References: <168781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168781#issuecomment-1100795950
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very puzzled that when testing with "nix-review wip" (these changes applied as WIP locally), under `fetchFromGithub`:

`hash = "sha256-3xIJkV/BC+qdMP2vsUr5wIwqzaz2uCV/j6VdC6uvzgY=";` works as expected. This is the hash in the PR.

`hash = "sha256-3xIJkV/BC+qdMP2vsUr5wIwqzaz2uCV/j6VdC6uvzgZ=";` also works! Note that the last letter is different. Huh???

`hash = "sha256-3xIJkV/BC+qdMP2vsUr5wIwqzaz2uCV/j6VdC6uvzgA=";` fails and complains about the mismatch in hex, not base64 SRI.
