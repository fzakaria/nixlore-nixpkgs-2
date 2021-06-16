From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linkerd-unstable contains no binary
Date: Wed, 16 Jun 2021 15:25:14 +0000
Message-ID: <113218.c862474815@nixpkgs.nixlore.dev>
In-Reply-To: <113218@nixpkgs.nixlore.dev>
References: <113218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113218#issuecomment-862474815
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect pointed Linkerd to stop working here:
```
commit 4e9f7bbf8573d07f7b0c87d97c026cd4aad5a758
Author: zowoq <59103226+zowoq@users.noreply.github.com>
Date:   Thu Oct 29 13:27:20 2020 +1000

    buildGo{Package,Module}: set trimpath in GOFLAGS
    
    Also drop removeReferencesTo
    
    -trimpath removes all file system paths from the compiled executable,
    this should improve reproducibility.

 pkgs/development/go-modules/generic/default.nix  | 14 +++-----------
 pkgs/development/go-packages/generic/default.nix | 13 +++----------
 2 files changed, 6 insertions(+), 21 deletions(-)
```
https://github.com/NixOS/nixpkgs/commit/4e9f7bbf8573d07f7b0c87d97c026cd4aad5a758

@zowoq How do you think this should be solved?
