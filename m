From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: add mips64el to list of bootstrap tarballs
Date: Tue, 01 Mar 2022 02:26:32 +0000
Message-ID: <162070.c1054920053@nixpkgs.nixlore.dev>
In-Reply-To: <162070@nixpkgs.nixlore.dev>
References: <162070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1054920053
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two commits in this PR.  The first one is actually #161158.  I have to include that commit in all of my PRs or else OfBorg will give me the "red X of death".

The second commit in this PR is what this PR is really for.  That commit is only two lines.  You can verify it on any architecture by running `pkgs/development/compilers/rust/print-hashes.sh` and verifying that the mips64el line it spits out matches exactly the line that this PR commits to `pkgs/development/compilers/rust/1_58.nix`.  As long as that line matches, the second commit in this PR is safe to merge.  Unfortunately the first commit needs to wait for #161158.

**_&lt;blink>I would really really really appreciate it if you could poke some of the other people with write access to get them to review and merge #161158.&lt;/blink>_**  That is the blocker almost all of my other mips64 PRs; none of the reviewers for any of the other PRs can merge them until that one is merged.  I would appreciate any help in escalating this.

Regarding access to mips64 hardware, Western Semiconductor has offered to donate two mips64el machines to nixpkgs, either with hosting (on our fiber) or without (we ship them to wherever you want).  One of these machines is the same rackmount cn6170 Octeon II with the 8gb RAM hack [that Debian uses](https://db.debian.org/machines.cgi?host=mips-aql-05).  The other machine is a much faster cn7130 Octeon III but it has soldered-down RAM (only 1gb).  We will donate more machines if nixpkgs is serious about using them.
