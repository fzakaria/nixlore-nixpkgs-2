From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Do a number of no-op cleanups for cross and darwin
Date: Thu, 06 May 2021 07:13:56 +0000
Message-ID: <121654.rc627142855@nixpkgs.nixlore.dev>
In-Reply-To: <121654.patch.470640e7fe53@nixpkgs.nixlore.dev>
References: <121654@nixpkgs.nixlore.dev> <121654.patch.470640e7fe53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121654#discussion_r627142855
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -50,15 +71,14 @@ in
> [...]
>    insert_dylib = callPackage ../os-specific/darwin/insert_dylib { };
>  
> -  iosSdkPkgs = darwin.callPackage ../os-specific/darwin/xcode/sdk-pkgs.nix {
> +  iosSdkPkgs = self.callPackage ../os-specific/darwin/xcode/sdk-pkgs.nix {
>      buildIosSdk = buildPackages.darwin.iosSdkPkgs.sdk;
>      targetIosSdkPkgs = targetPackages.darwin.iosSdkPkgs;
> -    xcode = darwin.xcode;
> +    xcode = self.xcode;

IIUC, this is implicit.
