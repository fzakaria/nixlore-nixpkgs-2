From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Fri, 13 May 2022 20:41:52 +0000
Message-ID: <171863.c1126478267@nixpkgs.nixlore.dev>
In-Reply-To: <171863@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#issuecomment-1126478267
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, @Mindavi.

Alrighty, I build packages on `{aarch64,x86_64}-darwin` and it doesn't appear that any of the changes to overrides in this PR broke any packages that were previously building. I did identify a bunch of packages that weren't building, and added a commit with fixes (see the comment on the commit for a list).

I wasn't able to quickly fix the following packages:
* `btw-rpc-explorer`: tries to do pull a Git repo that it doesn't have permission to access.
* `gatsby-cli`: missing dependency `node-gyp-build-optional-packages` which need's to be added to `node-packages.json`.
* `parcel`: same as above.
* `readability-cli`: can't patch a shebang that uses `env -S`, and due to how `installPhase` works for Node packages, it's not an easy fix since it's hard to patch the offending file manually.

I'll fix `gatsby-cli` and `parcel` in a separate PR.

Looks like there's another merge conflict now. I'll rebase on `master` again. Then again, I think this is good to merge.
