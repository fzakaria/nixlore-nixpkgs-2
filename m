From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-cursors: init at unstable-2022-06-17
Date: Sun, 17 Apr 2022 10:46:46 +0000
Message-ID: <166264.rc851737601@nixpkgs.nixlore.dev>
In-Reply-To: <166264.rc837992173@nixpkgs.nixlore.dev>
References: <166264@nixpkgs.nixlore.dev> <166264.rc837992173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166264#discussion_r851737601
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-cursors/default.nix b/pkgs/data/icons/whitesur-cursors/default.nix
> @@ -0,0 +1,26 @@
> +{ fetchFromGitHub, lib, stdenvNoCC }:
> +
> +stdenvNoCC.mkDerivation rec {

@SuperSandro2000 
I read `fetchFromGitHub` implementation and I noticed it's buggy.

When we specify `leaveDotGit = true`, it uses `fetchgit` as the fetcher and we can't specify `meta` together.
And when we don't specify `leaveDotGit`, it uses `fetchzip` as the fetcher and we can't specify `postFetch` together.
