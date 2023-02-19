From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wezterm: fix build against rust 1.67, remove outdated checkFlags
Date: Sun, 19 Feb 2023 23:02:19 +0000
Message-ID: <216973.rc1111339456@nixpkgs.nixlore.dev>
In-Reply-To: <216973.rc1111239899@nixpkgs.nixlore.dev>
References: <216973@nixpkgs.nixlore.dev> <216973.rc1111239899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216973#discussion_r1111339456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -204,7 +206,9 @@ in stdenv.mkDerivation rec {
>    passthru = {
>      llvm = llvmShared;
>      inherit llvmPackages;
> -    tests = { inherit fd; } // lib.optionalAttrs stdenv.hostPlatform.isLinux { inherit firefox thunderbird; };
> +    tests = {
> +      inherit fd ripgrep wezterm;

For python packages and key libraries we are doing the same, so that people have a chance to know if updates break things and in my experience it has a very positive effect on updates for core packages especially in the python ecosystem.

Also I don't think it matters if ofborg can build those packages on a typical pull request if we know that a breakage in them will affect lots of people and block the channel.
If we find better packages for fd and ripgrep we can of course replace them.

I don't see anything actionable or controversial in this thread, just some questions and since this affects more people than just me, I would like to continue to merge this.
