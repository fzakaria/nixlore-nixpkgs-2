From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: enable support for hash, sha512
Date: Sun, 05 Dec 2021 00:48:11 +0000
Message-ID: <147572.rc762495325@nixpkgs.nixlore.dev>
In-Reply-To: <147572.patch.43c94c0d55c8@nixpkgs.nixlore.dev>
References: <147572@nixpkgs.nixlore.dev> <147572.patch.43c94c0d55c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147572#discussion_r762495325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -12,8 +12,26 @@ in
> [...]
> +
> +  hash =
> +    if args ? hash then { outputHashAlgo = null; outputHash = args.hash; }
> +    else if args ? md5 then throw "fetchpatch does not support md5 anymore, please use sha256 or sha512"
> +    else if (args ? outputHash && args ? outputHashAlgo) then { inherit (args) outputHashAlgo outputHash; }
> +    else if args ? sha512 then { outputHashAlgo = "sha512"; outputHash = args.sha512; }
> +    else if args ? sha256 then { outputHashAlgo = "sha256"; outputHash = args.sha256; }
> +    else if args ? sha1 then { outputHashAlgo = "sha1";   outputHash = args.sha1; }

sha1 wasn't supported before and I am not sure if we should add support for weaker hash algorithms. I think we should treat this the same way as md5.
