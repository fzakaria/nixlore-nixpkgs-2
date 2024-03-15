From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 15 Mar 2024 11:02:54 +0000
Message-ID: <178717.rc1526107084@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1519528027@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1519528027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1526107084
X-GitHub-Login: SomeoneSerge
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

I just checked and `referencesByCount` expects `rootPaths` to be string-like
