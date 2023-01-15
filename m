From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: unbreak on darwin
Date: Sun, 15 Jan 2023 14:54:22 +0000
Message-ID: <210894.rc1070612908@nixpkgs.nixlore.dev>
In-Reply-To: <210894.patch.0c9f7eaae017@nixpkgs.nixlore.dev>
References: <210894@nixpkgs.nixlore.dev> <210894.patch.0c9f7eaae017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210894#discussion_r1070612908
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
>    depsBuildBuild = [ buildPackages.stdenv.cc ]; # needed for cross

This is what causes the behaviour in #210923, actually. Should be good when using `stdenv.cc` on x86_64-darwin.
