From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: alias vendorSha256 to vendorHash
Date: Tue, 11 Apr 2023 01:42:11 +0000
Message-ID: <225371.rc1162217346@nixpkgs.nixlore.dev>
In-Reply-To: <225371.patch.0e1d9c062ed6@nixpkgs.nixlore.dev>
References: <225371@nixpkgs.nixlore.dev> <225371.patch.0e1d9c062ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225371#discussion_r1162217346
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -157,14 +143,10 @@ let
> [...]
> -      } // (if (vendorHashType == "sha256") then {
> -        outputHashAlgo = "sha256";
> -        outputHash = vendorSha256;
> -      } else {
>          outputHash = vendorHash;
> -      }) // (lib.optionalAttrs (vendorHashType == "sri" && vendorHash == "") {
> +      } // lib.optionalAttrs (args' ? vendorSha256 || vendorHash == "") {
>          outputHashAlgo = "sha256";

```suggestion
        outputHashAlgo = if args' ? vendorSha256 || vendorHash == "" then "sha256" else null;
```

Passing `null` would make the structure simpler than using `lib.optionalAttrs`.
