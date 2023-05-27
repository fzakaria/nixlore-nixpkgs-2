From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: correct spelling in documentation and simplify the go-modules structure
Date: Sat, 27 May 2023 06:22:09 +0000
Message-ID: <234032.rc1207717537@nixpkgs.nixlore.dev>
In-Reply-To: <234032.patch.6634a21a7fea@nixpkgs.nixlore.dev>
References: <234032@nixpkgs.nixlore.dev> <234032.patch.6634a21a7fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234032#discussion_r1207717537
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -2,149 +2,152 @@
> [...]
> -      runHook preConfigure
> -      export GOCACHE=$TMPDIR/go-cache
> -      export GOPATH="$TMPDIR/go"
> -      cd "${modRoot}"
> -      runHook postConfigure
> -    '';
> +  go-modules =
> +    if (isNull vendorHash) then "" else

Sorry, in my previous comment I meant revert this:
```suggestion
  go-modules = if (isNull vendorHash) then "" else
```
