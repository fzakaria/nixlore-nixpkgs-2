From: "julian1" <julian1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: 6.0.11 -> 7.0.0
Date: Sat, 15 Apr 2023 07:41:32 +0000
Message-ID: <215985.c1509616287@nixpkgs.nixlore.dev>
In-Reply-To: <215985@nixpkgs.nixlore.dev>
References: <215985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215985#issuecomment-1509616287
X-GitHub-Login: julian1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've wound it back to the commit before this the Kicad version upgrade,

```
me@:~/devel/nixpkgs02/pkgs/applications/science/electronics/kicad$ git co  c8d22b3c2a8~1 .

me@:~/devel/nixpkgs02/pkgs/applications/science/electronics/kicad$ git s 
M  base.nix
M  default.niX
M  versions.nix
```

But it looks like the patch for the wxWidgets to handle the new versioning info is needed.
So added it back to base.nix,
But then patch just fails.
```
applying patch /nix/store/r9saygx8s3jz504qbb8142wf5i1x78kf-support-wxWidgets-subrelease-field
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/cmake/FindwxWidgets.cmake
|+++ b/cmake/FindwxWidgets.cmake
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
error: builder for '/nix/store/q0fmvc5ssy19f2b3axhimlm5c3cga4hp-kicad-base-6.0.11.drv' failed with exit code 1;
```
