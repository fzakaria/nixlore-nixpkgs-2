From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 11 Apr 2023 06:39:57 +0000
Message-ID: <225051.rc1162362922@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1162362922
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -309,16 +392,28 @@ let
> [...]
> +      buildGoModule: Either `vendorHash` or `vendorSha256` should be set.
> +      To use `vendorHash` instead of `vendorSha256` in `overrideAttrs`, set `vendorSha256` to "_unset" to effectively unset it.
> +    '';
> +    assert finalAttrs.goPackagePath != null -> throw ''
> +      buildGoModule: Unexpected attribute `goPackagePath`.
> +    '';
> +    previousAttrs.go-modules;
> +})

Don't change the comments for the throws.

```suggestion
    assert finalAttrs.vendorHash == "_unset" && finalAttrs.vendorSha256 == "_unset" -> throw "both `vendorHash` and `vendorSha256` set. only one can be set.";
       assert finalAttrs.goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
    '';
    previousAttrs.go-modules;
})
```
