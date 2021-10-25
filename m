From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] patchutils: add 0.4.2 variant + remove meta.executable + enable tests + fix inter-dependencies by wrapping
Date: Mon, 25 Oct 2021 14:37:44 +0000
Message-ID: <141567.rc735667999@nixpkgs.nixlore.dev>
In-Reply-To: <141567.patch.15e5ca6b369a@nixpkgs.nixlore.dev>
References: <141567@nixpkgs.nixlore.dev> <141567.patch.15e5ca6b369a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141567#discussion_r735667999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -500,7 +500,10 @@ with pkgs;
>  
>    mht2htm = callPackage ../tools/misc/mht2htm { };
>  
> -  fetchpatch = callPackage ../build-support/fetchpatch { };
> +  fetchpatch = callPackage ../build-support/fetchpatch { }
> +    // {
> +      tests = callPackages ../build-support/fetchpatch/tests.nix { };
> +    };

```suggestion
  fetchpatch = callPackage ../build-support/fetchpatch { } // {
    tests = callPackages ../build-support/fetchpatch/tests.nix { };
  };
```
