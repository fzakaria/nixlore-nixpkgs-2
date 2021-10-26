From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Tue, 26 Oct 2021 18:37:59 +0000
Message-ID: <141959.c952207802@nixpkgs.nixlore.dev>
In-Reply-To: <141959@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#issuecomment-952207802
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem. `stdenv.shell` is the path to the bash executable and not to a package. Using `stdenv.shellPackage` solved the problem.

I would say this PR is now ready to be merged.
