From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taco: init at 02-08-2022_unstable
Date: Fri, 26 May 2023 09:16:26 +0000
Message-ID: <233834.rc1206478040@nixpkgs.nixlore.dev>
In-Reply-To: <233834.rc1205953068@nixpkgs.nixlore.dev>
References: <233834@nixpkgs.nixlore.dev> <233834.rc1205953068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233834#discussion_r1206478040
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/taco/default.nix b/pkgs/development/libraries/taco/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv
> +, lib
> +, fetchgit
> +, cmake
> +, enablePython ? false
> +, python

Yes, usually `null` is an antipattern, but I think here it is ok. The problem is caused by the normal package, not the python package. Since the normal package lives outside the python subset setting it to null here seems to be necessary. I don't fully understand why this is the case. It seems to be a preferred solution by looking at similar packages.
