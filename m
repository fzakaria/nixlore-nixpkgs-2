From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: add vendorHash
Date: Thu, 28 Jul 2022 23:06:33 +0000
Message-ID: <183520.rc932743432@nixpkgs.nixlore.dev>
In-Reply-To: <183520.patch.4028f94cf58d@nixpkgs.nixlore.dev>
References: <183520@nixpkgs.nixlore.dev> <183520.patch.4028f94cf58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183520#discussion_r932743432
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -55,11 +57,24 @@
>  with builtins;
>  
>  assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
> +assert (vendorSha256 == "_unset" && vendorHash == "_unset") -> throw "either `vendorSha256` or `vendorHash` is required";
> +assert vendorSha256 != null && vendorSha256 != "_unset" && vendorHash != null && vendorHash != "_unset"

I think this still allows for both to be set and `null`, if I'm not mistaken.
