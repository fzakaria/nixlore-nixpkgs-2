From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: virt-manager: enable aarch64-darwin
Date: Wed, 30 Jun 2021 23:51:36 +0000
Message-ID: <128767.rc661881195@nixpkgs.nixlore.dev>
In-Reply-To: <128767.patch.57a385e5c21e@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev> <128767.patch.57a385e5c21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767#discussion_r661881195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17083,7 +17083,9 @@ in
>  
>    libversion = callPackage ../development/libraries/libversion { };
>  
> -  libvirt = callPackage ../development/libraries/libvirt { };
> +  libvirt = callPackage ../development/libraries/libvirt {
> +    inherit (darwin.apple_sdk.frameworks) Carbon AppKit;

```suggestion
    inherit (darwin.apple_sdk.frameworks) AppKit Carbon;
```
