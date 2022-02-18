From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: Bad configuration option: gssapikexalgorithms (on Fedora)
Date: Fri, 18 Feb 2022 20:07:12 +0000
Message-ID: <160527.c1045114855@nixpkgs.nixlore.dev>
In-Reply-To: <160527@nixpkgs.nixlore.dev>
References: <160527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160527#issuecomment-1045114855
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nixpkgs we have `openssh` and `openssh_gssapi` (amongst others). The default SSH package (`openssh`) doesn't support GSSAPI (IIRC and this issue seems to confirm it). IMO the problem is that the Nix package for Git hard-codes the SSH binary instead of discovering it via path. IMO we shouldn't do that (mainly as there are different SSH packages) but I do see the appeal under some circumstances (I haven't thought a lot about the advantages and drawbacks though). Not sure how others feel about that. An alternative could be to wrap the `git` binary and suffix (not prefix) `$PATH` (but that comes with other issues).

Currently we use https://github.com/NixOS/nixpkgs/blob/85d5d37f7c98c13b14a810377f16ecd692129979/pkgs/applications/version-management/git-and-tools/git/ssh-path.patch and

https://github.com/NixOS/nixpkgs/blob/85d5d37f7c98c13b14a810377f16ecd692129979/pkgs/applications/version-management/git-and-tools/git/default.nix#L60-L63

That part was added in 6579acd0157d0c7c96c02d58ee850e91685be5c3 (cc @zimbatm).

@kfajdsl for your case one of the following workarounds should work:
- `$GIT_SSH` (https://github.com/NixOS/nixpkgs/issues/160527#issuecomment-1043872968)
- Modifying `/etc/crypto-policies/back-ends/openssh.config` (as you already discovered it)
- Using overlays or something like `(git.override { openssh = openssh_gssapi; })` (not tested, likely contains some typos, etc.).
