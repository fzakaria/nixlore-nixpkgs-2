From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Mon, 02 Oct 2023 02:00:05 +0000
Message-ID: <256590.rc1342233478@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340479350@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340479350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1342233478
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -93,8 +93,6 @@ rec {
>    # Best effort static binaries. Will still be linked to libSystem,
>    # but more portable than Nix store binaries.
>    makeStaticDarwin = stdenv: stdenv.override (old: {
> -    # extraBuildInputs are dropped in cross.nix, but darwin still needs them

There’s no `hostPackages`, but I can use `pkgsHostTarget` (assuming the current pattern isn’t somehow avoiding an infinite recursion).
