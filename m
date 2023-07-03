From: "13k" <13k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/fetchgit: fails with repository containing submodules when enabling `leaveGitDir` and `fetchSubmodules`
Date: Mon, 03 Jul 2023 07:57:09 +0000
Message-ID: <240797.c1617568794@nixpkgs.nixlore.dev>
In-Reply-To: <240797@nixpkgs.nixlore.dev>
References: <240797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240797#issuecomment-1617568794
X-GitHub-Login: 13k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test right now, but from a cursory reading, I think it indeed does, because it changed behavior from A) manually getting all submodules urls and manually cloning the repos, which will result in `.git` **directories**, to B) `git submodule update --init --recursive`, which generates `.git` **files**, like I described above.
