From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: remove modSha256
Date: Wed, 22 Jul 2020 03:22:49 +0000
Message-ID: <93513.rc458510736@nixpkgs.nixlore.dev>
In-Reply-To: <93513.patch.e567b21bfee3@nixpkgs.nixlore.dev>
References: <93513@nixpkgs.nixlore.dev> <93513.patch.e567b21bfee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93513#discussion_r458510736
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/old.nix b/pkgs/development/go-modules/generic/old.nix
> @@ -1,229 +0,0 @@
> [...]
> -      cd "${modRoot}"
> -      runHook postConfigure
> -    '';
> -
> -    buildPhase = args.modBuildPhase or ''
> -      runHook preBuild
> -
> -      go mod download

Currently `go mod vendor` prunes non-package directories https://github.com/golang/go/issues/26366, which caused various regressions  https://github.com/NixOS/nixpkgs/issues/89310 https://github.com/NixOS/nixpkgs/issues/89128 , and `vend` might not solve some cases https://github.com/NixOS/nixpkgs/pull/89453

So, I was thinking that we could use `go mod download` to generate the vendor directory, which seem to be the recommended way to vendorize https://github.com/go-modules-by-example/index/blob/master/012_modvendor/README.md. What do you think?
