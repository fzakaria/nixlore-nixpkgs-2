From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitMinimal: build without gettext
Date: Sun, 13 Dec 2026 11:26:44 +0000
Message-ID: <598661.c7671338854@nixpkgs.nixlore.dev>
In-Reply-To: <598661@nixpkgs.nixlore.dev>
References: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661#issuecomment-7671338854
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213112644.u4OEHz5P2qpgQoPh9g_bDkWpqGInI8M5_Zp0wy4eCU4@z>

Build of `gitMinimal`, `git`, `gitSVN` and `gitFull`, plus `.passthru.tests` excluding `buildbot-integration` for all four packages, confirmed on `x86_64-linux` at each of the three commits in this PR.

Horrid build command, using cherry-picked commits per https://github.com/me-and/nixpkgs/tree/git-minimal-no-gettext-testing ([permalink](https://github.com/me-and/nixpkgs/tree/2e0833e4049e06e3ef1db1fdf2395ad289623b55)) to avoid rebuilding the world:

```bash
nom build --keep-going .?ref={c88c2237b,fc03e96f1751,66f2db4e,2e0833e404}#git{{Minimal,,SVN,Full}{,.passthru.tests.{cached-prefetch-avoids-fetch,collect-rev,deep-describe-tag,describe-tag,describe-tag-and-parent-rev,describe-tag-from-rev,dumb-http-signed-tag,fetchTags,leave-git,parent-rev,parent-rev-nogit,prefetch-git-no-add-path,rootDir,simple,simple-deep,simple-deep-nogit,simple-deep-tag,simple-deep-tag-nogit,simple-tag,sparseCheckout,sparseCheckoutNonConeMode,submodule-deep,submodule-leave-git,submodule-leave-git-deep,submodule-revision-count,submodule-simple,withGitConfig,withInstallCheck}},{SVN,Full}.passthru.tests.git-svn-version}
```
