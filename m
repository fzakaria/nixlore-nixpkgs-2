From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockknock: enable on darwin
Date: Fri, 12 Nov 2021 15:48:04 +0000
Message-ID: <145469.rc748393233@nixpkgs.nixlore.dev>
In-Reply-To: <145469.rc747896323@nixpkgs.nixlore.dev>
References: <145469@nixpkgs.nixlore.dev> <145469.rc747896323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145469#discussion_r748393233
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/knockknock/default.nix b/pkgs/tools/security/knockknock/default.nix
> @@ -1,14 +1,13 @@
>  { lib, fetchFromGitHub, python2Packages, hping }:
> -let
> -  rev  = "bf14bbff";
> -in python2Packages.buildPythonApplication rec {
> -  pname = "knockknock-r";
> -  version = rev;
> +
> +python2Packages.buildPythonApplication rec {

BTW, I tried to build it with Python 3 before merging this PR. But it obvious just by looking at the prints as statements (https://github.com/moxie0/knockknock/blob/bf14bbffc5f1d2105cd1d955dabca26b3faa0db4/knockknock.py#L103) that this is never going to work unless someone forks the project and create a Python 3 compatible version.
