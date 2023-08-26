From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fixing import bug for built-in hooks
Date: Sat, 26 Aug 2023 22:29:16 +0000
Message-ID: <251418.c1694513636@nixpkgs.nixlore.dev>
In-Reply-To: <251418@nixpkgs.nixlore.dev>
References: <251418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251418#issuecomment-1694513636
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I fixed it by patching pre-commit to only expose the calling environment's `PATH` and `PYTHONPATH` to the hook runner if they're written in the `system` language.  This broke the internal hooks (which are also `system`), so I created a new language (`meta`) for these. 

- `meta` -> sees PATH and PYTHONPATH as prepared by nix
- `system` -> sees the calling environment's PATH and PYTHONPATH
- others -> pre-commit manages its environment so that its is isolated from both (no change here)

meta hooks are hard-coded into pre-commit.  So far as I know, nobody is extending them.  So this distinction need not be thought about by users (:crossed_fingers:).
