From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: add vendorHash
Date: Fri, 29 Jul 2022 22:04:46 +0000
Message-ID: <183520.rc933642626@nixpkgs.nixlore.dev>
In-Reply-To: <183520.patch.4028f94cf58d@nixpkgs.nixlore.dev>
References: <183520@nixpkgs.nixlore.dev> <183520.patch.4028f94cf58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183520#discussion_r933642626
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -55,11 +58,24 @@
>  with builtins;
>  
>  assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
> +assert (vendorSha256 == "_unset" && vendorHash == "_unset") -> throw "either `vendorHash` or `vendorHash` is required";
> +assert vendorSha256 != null && vendorSha256 != "_unset" && vendorHash != null && vendorHash != "_unset"

> I think this still allows for both to be set and null, if I'm not mistaken.

Sorry, I missed this the first time. As Sandro says don't we only want to allow one to be set? e.g.

```suggestion
assert (vendorSha256 != "_unset" && vendorHash != "_unset")
```
