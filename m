From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Fri, 30 Apr 2021 17:15:02 +0000
Message-ID: <121250.rc624036579@nixpkgs.nixlore.dev>
In-Reply-To: <121250.r649423271@nixpkgs.nixlore.dev>
References: <121250@nixpkgs.nixlore.dev> <121250.r649423271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250#discussion_r624036579
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1688,7 +1688,13 @@ in
>  
>    b3sum = callPackage ../tools/security/b3sum {};
>  
> -  backblaze-b2 = callPackage ../development/tools/backblaze-b2 { };
> +  backblaze-b2 = callPackage ../development/tools/backblaze-b2 {
> +    python3Packages = python3Packages.override {
> +      overrides = self: super: {
> +        arrow = python3Packages.callPackage ../development/python-modules/arrow/2.nix { };

`self.callPackage` is the correct `callPackage` to use. In this case it won't matter because you change only one attribute, but still, we should avoid bad examples.

Please perform the override inside the expression of `backblaze-b2` to reduce bloat in `all-packages.nix`.
