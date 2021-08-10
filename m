From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnvBubblewrap: generalize for non-x86_64
Date: Tue, 10 Aug 2021 18:02:14 +0000
Message-ID: <110303.rc686203815@nixpkgs.nixlore.dev>
In-Reply-To: <110303.patch.693498cdd467@nixpkgs.nixlore.dev>
References: <110303@nixpkgs.nixlore.dev> <110303.patch.693498cdd467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110303#discussion_r686203815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -32,7 +32,7 @@ let
>  
>    # list of packages which are installed for both x86 and x86_64 on x86_64
>    # systems
> -  multiPaths = multiPkgs pkgsi686Linux;
> +  multiPaths = lib.optional isx86_64 (multiPkgs pkgsi686Linux);

This is still quite a bit different from https://github.com/NixOS/nixpkgs/pull/132963, in which this will also remove the `32bit` versions of all the packages. where as the other will only exclude `glibc_multi`
