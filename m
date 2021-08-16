From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Mon, 16 Aug 2021 15:00:10 +0000
Message-ID: <134215.c899580988@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899580988
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New warning format:
```
warning: creating dangling symlink `/nix/store/ii8ny2vhsixkvliicklgfjkg6carbbya-dangling-first/bin' -> `/nix/store/38znrrrhivmnrl8s2hcx45xw6ynchmf2-danglingSymlink/bin' -> `/does/not/exist'
error: collision between `/nix/store/kqcpq6s6bqi82vkg08sgdhfjs9pyzwjz-collidingDir/bin' and dangling symlink `/nix/store/38znrrrhivmnrl8s2hcx45xw6ynchmf2-danglingSymlink/bin'
```
I have trouble with including tests for these changes, because what needs to be tested is how the build fails, which in turn triggers an evaluation failure. Could try running nix in the sandbox, but meh. So for now scratch the tests. I've tested the following scenarios manually:
* buildEnv with dangling symlink first and colliding directory second
* buildEnv with colliding directory first and dangling symlink second
* buildEnv with some pathsToLink set to dangling symlink
* buildEnv with some pathsToLink set to non-directory files
* buildEnv without pathsToLink, top level not a directory

and all of them correctly fail with understandable error messages.
Ready to merge from my side, but open to further discussion if needed.
