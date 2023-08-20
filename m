From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Lemmy Caddy config static path handling
Date: Sun, 20 Aug 2023 01:48:43 +0000
Message-ID: <249612.c1685152150@nixpkgs.nixlore.dev>
In-Reply-To: <249612@nixpkgs.nixlore.dev>
References: <249612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249612#issuecomment-1685152150
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada This actually shouldn't be undefined. It should be the hash to make the cache work properly.
https://github.com/LemmyNet/lemmy-ui/commit/751495702cc9f84271ff75ab876d5eb16a8a9b1e

Currently when building `lemmy-ui`, it seemingly fails to detect the git hash, and it ends up being `undefined` in the code - that's why it's getting at that path.
I've tried to fix this by adding `leaveDotGit = true;` to the `fetchFromGitHub` in the `lemmy-ui` package, but it didn't help. It's still `undefined`.
