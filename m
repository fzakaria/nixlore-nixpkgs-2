From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sun, 29 Oct 2023 11:00:18 +0000
Message-ID: <257780.rc1375414487@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1375320207@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1375320207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1375414487
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,243 +1,51 @@
> [...]
> -, mesa
> -, runCommand
> +{ lib
> +, stdenv
> +, llvmPackages_10
> +, darwin
> +, callPackage
> +, python310

Well, my thinking was: ok, both `default.nix` and `generic.nix` take `python` as an argument (now `python310Packages` and `pythonPackages` resp.), so I can override either of them if I want to patch python. I probably want to do the most local override I can, i.e. `blender.override`. But is it safe, and how do I know whether `blender` consumes something else from `blenderVersions` that might have remembered the old python? (the answer is to read the code obviously)

Although now both should work, so maybe anything goes
