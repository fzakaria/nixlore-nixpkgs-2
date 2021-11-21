From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sun, 21 Nov 2021 05:57:43 +0000
Message-ID: <146583.c974760732@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-974760732
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I really don't want a mass rebuild here so this can go to 21.11 easily (at most a simple backport).

Ah, good point. Branchoff is drawing near so if buildInputs works okay we can stick with that for now.

> What's the current behavior of directly using another drv in string interpolation in drv? Does it act like nativeBuildInputs, buildInputs, or neither?

Splicing doesn't happen for string interpolation and other literal uses, so unless it's explicitly selected from another package set in the top-level callPackage call, it acts like buildInputs (`pkgs.*`).
