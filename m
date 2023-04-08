From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ModuleBuild and .FileBaseDir: fix cross-compilation WIP
Date: Sat, 08 Apr 2023 19:51:43 +0000
Message-ID: <222427.c1500965566@nixpkgs.nixlore.dev>
In-Reply-To: <222427@nixpkgs.nixlore.dev>
References: <222427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222427#issuecomment-1500965566
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The differences between perl and perl.mini in case of cross compilation are:

1. Scrips in bin/ point to the wrong perl interpreter. These scripts will not run on the target.
2. Target specific module directory is wrong. The directory name should be aarch64-linux/, but it is named x86_64-linux-thread-multi/.

I will mark this PR as WIP as long we did not fix these issues.
