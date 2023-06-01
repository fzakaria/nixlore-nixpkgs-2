From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Thu, 01 Jun 2023 11:42:06 +0000
Message-ID: <234070.rc1213023797@nixpkgs.nixlore.dev>
In-Reply-To: <234070.patch.29124b85cf8c@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.patch.29124b85cf8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1213023797
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -182,6 +182,20 @@ in lib.makeExtensible (self: {
>      sha256 = "sha256-hNHfvmb1bIWwqFT5nesQgwh4V0OlyZHxj5ZVSQbZ+p4=";
>    };
>  
> +  # The minimum Nix version supported by Nixpkgs

```suggestion
  # The minimum Nix version supported by Nixpkgs
  # Note that some functionality *might* have been backported into this Nix version,
  # making this package an inaccurate representation of what features are available
  # in the actual lowest minver.nix *patch* version.
```

We generally don't backport a lot, and probably 2.3.0(1?) is not relevant anymore anyway, but testing against this may give a false sense of ~~security~~ correctness.
