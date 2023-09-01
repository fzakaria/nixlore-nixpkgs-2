From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/impure.nix: fix overlay directory check
Date: Fri, 01 Sep 2023 14:58:13 +0000
Message-ID: <249165.c1702891378@nixpkgs.nixlore.dev>
In-Reply-To: <249165@nixpkgs.nixlore.dev>
References: <249165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249165#issuecomment-1702891378
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I assumed that would be circular (probably biased by thinking the original author had a good reason to redefine `isDir` inline), but I guess it will work just like this one in `default.nix`? https://github.com/NixOS/nixpkgs/blob/1c1df7f74e38cd208cec3b69d3e2ee9683f4a70a/pkgs/top-level/default.nix#L50

Edit: I've confirmed locally that using `isDir = (import ../../lib).filesystem.pathIsDirectory;` (one-line diff) works and fixes my issues with overlays.
