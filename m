From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitIdFromGitRepo: fix stackoverflow if many branches are used.
Date: Fri, 17 Jul 2020 14:04:33 +0000
Message-ID: <93337.c660125265@nixpkgs.nixlore.dev>
In-Reply-To: <93337@nixpkgs.nixlore.dev>
References: <93337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93337#issuecomment-660125265
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO a function like `commitIdFromGitRepo` shouldn't exist in the first place. Nix is not a general purpose language and we shouldn't be processing `.git` internal files from Nix expressions. It's better to use builtin functions like `fetchGit` or `fetchTree` that give you the revision without any magic.
