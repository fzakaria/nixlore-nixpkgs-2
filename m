From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Mon, 11 Mar 2024 10:55:44 +0000
Message-ID: <178717.rc1519528027@nixpkgs.nixlore.dev>
In-Reply-To: <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1519528027
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -815,6 +815,36 @@ rec {
>          writeDirectReferencesToFile (writeText "string-file" string);
>  
>  
> +  /**
> +   * Write the references (i.e. the runtime dependencies in the Nix store) of the elements in `paths' to a file.
> +   */

Could you move this to the manual, `doc/build-helpers/trivial-build-helpers.chapter.md`?

What to do was unclear, so I've opened
- https://github.com/NixOS/nixpkgs/pull/294944
