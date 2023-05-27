From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: correct spelling in documentation and simplify the go-modules structure
Date: Sat, 27 May 2023 06:01:35 +0000
Message-ID: <234032.rc1207705508@nixpkgs.nixlore.dev>
In-Reply-To: <234032.patch.6634a21a7fea@nixpkgs.nixlore.dev>
References: <234032@nixpkgs.nixlore.dev> <234032.patch.6634a21a7fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234032#discussion_r1207705508
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -2,63 +2,65 @@
> [...]
>  assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
>  assert (args' ? vendorHash && args' ? vendorSha256) -> throw "both `vendorHash` and `vendorSha256` set. only one can be set.";
>  
>  let
>    args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" "vendorHash" ];
>  
> -  go-modules = if (vendorHash != null) then stdenv.mkDerivation (let modArgs = {
> +  go-modules = if (isNull vendorHash) then "" else

> https://nixos.org/manual/nix/stable/language/builtins.html#builtins-isNull
> This function is deprecated; just write e == null instead.
