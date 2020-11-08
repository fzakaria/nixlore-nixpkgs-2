From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vdirsyncer: deprecate vdirsyncerStable
Date: Sun, 08 Nov 2020 09:41:29 +0000
Message-ID: <103073.r525790794@nixpkgs.nixlore.dev>
In-Reply-To: <103073@nixpkgs.nixlore.dev>
References: <103073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103073#pullrequestreview-525790794
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your work. When I read the changes made by the commit in this PR, I see:

- `stable.nix` was deleted and `vdirsyncerStable` is deprecated;
- `default.nix` is changed significantly.

I think the story your commits should tell is something like:

- what was in `default.nix` is deleted
- `stable.nix` becomes the new default

To tell this story, I think I would decompose the PR into 2 commits:

1. The first commit deletes `default.nix` and makes `vdirsyncer` points to `stable.nix`
2. The second commit renames `stable.nix` into `default.nix`

The deprecation of `vdirsyncerStable` can happen in any of these 2 commits or a third one. I would put it in a third commit because I like small and atomic commits but that's up to you.
