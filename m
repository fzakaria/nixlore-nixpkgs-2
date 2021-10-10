From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Sun, 10 Oct 2021 18:08:37 +0000
Message-ID: <140701.c939527114@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-939527114
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback everyone.

I am now working on adding 'true' prefetch support, so that one can run prefetch-yarn-deps, it will fetch dependencies, add the dir to the nix store and output the FOD hash. Comparable to how users use nix-prefetch-git outside the fetchgit builder. This will be useful for the update scripts.
Will add back the packages one by one with proper update scripts afterwards.

I really like the idea of carrying along the yarn.lock that was used to generate the FOD as passthru/metadata, I hadn't thought of that! Will implement an optional check in mkYarnPackage, that compares the lockfiles if offlineCache has a yarnLock attribute.
