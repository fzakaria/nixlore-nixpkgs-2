From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Mon, 30 Oct 2023 19:36:30 +0000
Message-ID: <258614.c1785912860@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1785912860
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rrbutani 

You can use `git diff-tree` to see that the contents of the git directory and the llvm directory are almost identical on the `llvmPackages_17: init` commit as it stands curently.

(Note: this command is written to continue to work even in the face of rebases but it requires you have the branch for this pull request checked out)

```
$ git diff-tree -r $(git rev-parse $(git rev-parse 'HEAD^{/llvmPackages_17: init}'):pkgs/development/compilers/llvm/{git,17})
[EDIT: removed because the output was incorrect]
```

~So that commit adds only the `cpu_subtype_arm64e_replacement.patch` patch, apparently. You can also verify this with `git diff --no-index 17 git` if you have the init commit checked out.~. This statement was based on a borked patch I had locally, apologies. [See this comment](https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1788018224).
