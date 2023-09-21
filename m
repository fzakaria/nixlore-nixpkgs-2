From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: add mkAllocModule
Date: Thu, 21 Sep 2023 15:01:23 +0000
Message-ID: <248736.rc1333213084@nixpkgs.nixlore.dev>
In-Reply-To: <248736.patch.f159f9b0e8ef@nixpkgs.nixlore.dev>
References: <248736@nixpkgs.nixlore.dev> <248736.patch.f159f9b0e8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248736#discussion_r1333213084
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/declare-mkAllocatorModule.nix b/lib/tests/modules/declare-mkAllocatorModule.nix
> @@ -0,0 +1,44 @@
> [...]
> +    validateFunc = x: (lib.types.port.check x) && (x > 1024);
> +  };
> +
> +  variations = [ "expected" "missing_value" "conflict" "invalid" ];
> +in
> +
> +{
> +  options = lib.foldl' (old: next_variaton: old // {

`genAttrs` or even `mapAttrs` would be nicer.
