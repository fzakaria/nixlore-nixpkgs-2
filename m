From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Fri, 16 Feb 2024 15:21:40 +0000
Message-ID: <256115.rc1492631289@nixpkgs.nixlore.dev>
In-Reply-To: <256115.patch.933edf09bb99@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev> <256115.patch.933edf09bb99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#discussion_r1492631289
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20484,6 +20484,19 @@ with pkgs;
> [...]
>  
> +  alice-vision = callPackage ../by-name/al/alice-vision/package.nix {
> +    inherit (llvmPackages) openmp;
> +  };
> +
> +  alice-vision_3_0_0 = pkgs.alice-vision.overrideAttrs (old: rec {
> +    version = "3.0.0";
> +    src = old.src // {

```suggestion
    src = old.src.override {
```
