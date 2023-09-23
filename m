From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv.mkDerivation: Reject MD5 in outputHash
Date: Sat, 23 Sep 2023 22:25:05 +0000
Message-ID: <255150.rc1335074120@nixpkgs.nixlore.dev>
In-Reply-To: <255150.patch.87c22100a689@nixpkgs.nixlore.dev>
References: <255150@nixpkgs.nixlore.dev> <255150.patch.87c22100a689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255150#discussion_r1335074120
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -165,6 +165,9 @@ let
>  
>  , ... } @ attrs:
>  
> +assert attrs ? outputHash ->
> +  import ./hash-constraints.nix { inherit lib; } attrs;
> +

There's already an eval-time assertion on line 220, I'd inline the entire check there like this:

```nix
if args.outputHashAlgo or "" == "md5" || lib.hasPrefix "md5-" (outputHash or "") then
  throw "Rejecting insecure ${algo} hash '${outputHash}'"
else
```

This should use less memory.
