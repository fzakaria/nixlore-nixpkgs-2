From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitIdFromGitRepo: fix stackoverflow if many branches are used.
Date: Fri, 17 Jul 2020 18:20:02 +0000
Message-ID: <93337.c660267529@nixpkgs.nixlore.dev>
In-Reply-To: <93337@nixpkgs.nixlore.dev>
References: <93337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93337#issuecomment-660267529
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO a function like `commitIdFromGitRepo` shouldn't exist in the first place. Nix is not a general purpose language and we shouldn't be processing `.git` internal files from Nix expressions. It's better to use builtin functions like `fetchGit` or `fetchTree` that give you the revision without any magic.

`fetchGit` would be a lot slower though since it copies everything to the nix store.
