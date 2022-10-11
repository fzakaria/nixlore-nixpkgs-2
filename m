From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Tue, 11 Oct 2022 19:43:12 +0000
Message-ID: <195556.c1275188587@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1275188587
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, why does this occur:

The CMake script looks for the submodules' `.git/` directory to detect if they have been fetched. `fetchFromGitHub` / `fetchgit` remove the `.git/` directories by default, you can tell them to keep them with `leaveDotGit = true`, but [the results from that are non-deterministic and may cause hash mismatches](https://github.com/NixOS/nixpkgs/issues/8567). You might be better off just commenting out this line in `postPatch` to disable the check: https://github.com/Vita3K/Vita3K/blob/45bdd66556b6c6c49411c58c0aeb8f12973cf40c/external/CMakeLists.txt#L22

Edit: I didn't notice that you were using `deepClone = true`. AFAICT that should already enable `leaveDotGit`, hmm…
