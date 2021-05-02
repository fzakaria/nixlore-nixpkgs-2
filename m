From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Sun, 02 May 2021 08:45:53 +0000
Message-ID: <121250.rc624657114@nixpkgs.nixlore.dev>
In-Reply-To: <121250.rc624036579@nixpkgs.nixlore.dev>
References: <121250@nixpkgs.nixlore.dev> <121250.rc624036579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250#discussion_r624657114
X-GitHub-Login: vojta001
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

Thanks to pointing this out. I'm still learning the correct approach .
