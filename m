From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitIdFromGitRepo: fix stackoverflow if many branches are used.
Date: Fri, 17 Jul 2020 18:29:24 +0000
Message-ID: <93337.c660271881@nixpkgs.nixlore.dev>
In-Reply-To: <93337@nixpkgs.nixlore.dev>
References: <93337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93337#issuecomment-660271881
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess an @edolstra -approved solution might be making `builtins.fetchGit` lazier, so that it only imports the path into the store when the value of `outPath` is used, allowing access to `rev` and `revCount` without importing it into the store?
