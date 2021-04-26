From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 26 Apr 2021 13:14:02 +0000
Message-ID: <119942.rc620283755@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc619701778@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc619701778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r620283755
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -1,11 +1,11 @@
> -{ lib, stdenv, fetchurl }:
> +{ lib, runCommand, stdenv, fetchurl }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation ({ this, ... }: {

I've reintroduced the `rec` keyword, so the changes are minimal. It wasn't unreadable before and now it's barely changed at all.

Now `version` is in scope again, which, if you override it won't affect `src`, as usual. That's the way derivations are currently written. In my opinion, `this.version` has better behavior, you don't have to agree and I'm ok to stick to the old format until the community decides otherwise. I'm only interested in making `passthru` behave correctly. The ability to use `src = f this.version;` is just side-catch.
