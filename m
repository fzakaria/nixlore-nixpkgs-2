From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow overriding common.nix
Date: Fri, 13 Jan 2023 02:46:51 +0000
Message-ID: <210325.rc1068867643@nixpkgs.nixlore.dev>
In-Reply-To: <210325.patch.97c335216ddd@nixpkgs.nixlore.dev>
References: <210325@nixpkgs.nixlore.dev> <210325.patch.97c335216ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210325#discussion_r1068867643
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -153,5 +154,6 @@ callPackage ./common.nix { inherit stdenv; } {

the preInstall on line 77 is now running instead of being nulled when build != host

https://github.com/NixOS/nixpkgs/blob/0de5723451490540e7f6a9b6d1015f8f1b04bfc8/pkgs/development/libraries/glibc/common.nix#L270-L272


it was added in 
https://github.com/nixos/nixpkgs/commit/25edc476fd9fe1bd8bedf571d218ba4f27fb5a27


move the conditional to the preInstall
