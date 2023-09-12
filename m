From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: shallow clone for submodules
Date: Tue, 12 Sep 2023 05:50:31 +0000
Message-ID: <254172.c1715013020@nixpkgs.nixlore.dev>
In-Reply-To: <254172@nixpkgs.nixlore.dev>
References: <254172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254172#issuecomment-1715013020
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have found that using `fetchSubmodules` and `leaveDotGit` or `deepClone` together, it will cause an error. The error message is like below.

```
...
fatal: not a git repository (or any parent up to mount point /)
```

looking at the script, I can see that it is trying to change directory into a `.git` in the submodule, which is a file, making it fail.

Looking through nixpkgs, I can only see 1 package which has both options enabled (and it is gated by `NIXPKGS_ALLOW_INSECURE=1`). Which means this is not a big issue now but worth debugging.

I will update this PR with some test cases to reproduce the results, and change this to a Draft for now.
