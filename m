From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Tue, 27 Dec 2022 06:32:00 +0000
Message-ID: <194634.rc1057469470@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc990352327@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc990352327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1057469470
X-GitHub-Login: LunNova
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

> because of the two nested package sets

I don't understand why we have this and I haven't worked out the right way to override part of the tools package set and have it picked up by the others that should depend on it. It's very weird.

The other package sets we have that have multiple layers seem to be constructed differently with makeScope for both parts and llvm doesn't use that. It uses makeExtensible but only for the inner one.
