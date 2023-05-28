From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cantor: fix linking libR.so and add patch which fixes issue with nix-installed julia
Date: Sun, 28 May 2023 22:45:08 +0000
Message-ID: <234479.c1566290157@nixpkgs.nixlore.dev>
In-Reply-To: <234479@nixpkgs.nixlore.dev>
References: <234479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234479#issuecomment-1566290157
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested different methods of installing julia
- using `nix-shell -p julia` to load a shell with julia on the path works
- using `nix profile install nixpkgs#julia` to install julia in my profile does not work (it complains about symlinks as show in the screenshot).

The only mention of `symlink` in the cantor code (excluding localization files) is in https://invent.kde.org/education/cantor/-/blob/master/src/backends/julia/juliabackend.cpp#L84. I believe that this logic was first introduced in https://invent.kde.org/education/cantor/-/commit/1e144559c034ff70b23b3d6b5c1b7b28dbf8af18. 

Since there wasnt an associated explanation and this logic is only present in the julia backend, I tested a build with this logic removed. I believe that it works even if the path is a symlink. I'll try to ask why this logic exists and if it can be safely patched out.

For now, the updated derivation includes the patch

Edit: 
KDE bug report: https://bugs.kde.org/show_bug.cgi?id=470381
