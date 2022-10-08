From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Sat, 08 Oct 2022 01:30:21 +0000
Message-ID: <194634.rc990569370@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc990352327@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc990352327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990569370
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -15,24 +15,73 @@
> [...]
> +  # }
> +# By default, we'll try to fetch a release from `github:llvm/llvm-project`
> +# corresponding to the `gitRelease` or `officialRelease` specified.
> +#
> +# You can provide your own LLVM source by specifying this arg but then it's up
> +# to you to make sure that the LLVM repo given matches the release configuration
> +# specified.
> +, monorepoSrc ? null

I'm going to leave the defensive check part of the commit in since that actually would trigger rebuilds if added in later.

I think it's a decent safeguard to have anyways.

https://github.com/NixOS/nixpkgs/blob/5a831a41759079fcc0e8bb43e3bcc6f82c59c0a2/pkgs/development/compilers/llvm/15/llvm/default.nix#L114-L144
