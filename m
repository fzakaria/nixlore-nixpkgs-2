From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmake: init at 2.6.7
Date: Sat, 18 Jun 2022 13:50:42 +0000
Message-ID: <177881.rc900915909@nixpkgs.nixlore.dev>
In-Reply-To: <177881.rc900442464@nixpkgs.nixlore.dev>
References: <177881@nixpkgs.nixlore.dev> <177881.rc900442464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177881#discussion_r900915909
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +let
> +in
> +stdenv.mkDerivation rec {
> +  pname = "xmake";
> +  version = "2.6.7";
> +
> +  src = fetchgit {
> +    url = "https://github.com/xmake-io/xmake";

> It depends on git submodules, fetchFromGitHub didn't checkout recusive. that's leads to a compile error.

It's possible to fetch submodules with `fetchFromGitHub`, add `fetchSubmodules = true`.
