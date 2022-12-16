From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Fri, 16 Dec 2022 09:30:14 +0000
Message-ID: <194345.rc1050537766@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1015913085@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1015913085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1050537766
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,32 @@
> [...]
> +
> +```nix
> +mkBinaryCache {
> +  rootPaths = [hello];
> +}
> +```
> +
> +- `rootPaths` specifies a list of root derivations. The transitive closure of these derivations will be copied into the cache.

Okay then, with apologies I'm going to leave it as-is and resolve this comment.

I might have said this before, but if you'd accept some advice -- I really don't think this is an appropriate or effective way to go about obtaining changes to the docs. If there's going to be a change to how the docs are written, then that deserves a full and public discussion process. At a minimum, the people who wrote the docs the way they currently are deserve a chance to weigh in. If I were a docs contributor and found that someone had forced through a convention change via drive-by on someone else's PR, without review, then I might be upset. Especially if it wasn't universally obvious that the change is an improvement.

On the positive side, you can be the one to drive the changes you want to see! The first obvious step would be to write the authoritative style guide and get it discussed and approved. And if that goes well, the next step would be to write incremental PRs to transform the docs. Maybe add a link to the style guide to the GitHub PR message, or make a git hook that fires when people touch the docs, or a even come up with a linter. That's the sort of process I'm accustomed to seeing on big open-source projects.

As always I appreciate the review and wish you luck on your documentation-improving missions.
