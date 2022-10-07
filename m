From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix build for no_std targets
Date: Fri, 07 Oct 2022 08:39:42 +0000
Message-ID: <190697.rc989842099@nixpkgs.nixlore.dev>
In-Reply-To: <190697.patch.bac7ee320820@nixpkgs.nixlore.dev>
References: <190697@nixpkgs.nixlore.dev> <190697.patch.bac7ee320820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190697#discussion_r989842099
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -28,7 +28,7 @@ in
>    lib = lib';
>  
>    # Backwards compat before `lib` was factored out.
> -  inherit (lib') toTargetArch toTargetOs toRustTarget toRustTargetSpec;
> +  inherit (lib') toTargetArch toTargetOs toRustTarget toRustTargetSpec toRustTargetNoStd;

```suggestion
  inherit (lib') toTargetArch toTargetOs toRustTarget toRustTargetSpec IsNoStdTarget;
```
