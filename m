From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-review shows error on master branch, possibly related to `emscriptenPackages.json_c`
Date: Thu, 23 Feb 2023 23:46:08 +0000
Message-ID: <217889.c1442581350@nixpkgs.nixlore.dev>
In-Reply-To: <217889@nixpkgs.nixlore.dev>
References: <217889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217889#issuecomment-1442581350
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also affects staging branch.

```
[davidak@gaming:~/code/nixpkgs]$ nix-build https://github.com/NixOS/nixpkgs/archive/refs/heads/staging.zip -A emscriptenPackages.json_c
error: cannot coerce a set to a string

       at /nix/store/vs7phvy95y2gac3m6f4mkjc1qvrynbaq-source/pkgs/top-level/emscripten-packages.nix:145:7:

          144|       # we need to reset this setting!
          145|       env = (old.env or { }) // { NIX_CFLAGS_COMPILE = ""; };
             |       ^
          146|       dontStrip = true;
```
