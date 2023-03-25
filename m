From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: fix x86_64-darwin build
Date: Sat, 25 Mar 2023 17:00:05 +0000
Message-ID: <223094.rc1148402663@nixpkgs.nixlore.dev>
In-Reply-To: <223094.rc1148400501@nixpkgs.nixlore.dev>
References: <223094@nixpkgs.nixlore.dev> <223094.rc1148400501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223094#discussion_r1148402663
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12077,7 +12077,9 @@ with pkgs;
>  
>    sigil = libsForQt5.callPackage ../applications/editors/sigil { };
>  
> -  signalbackup-tools = darwin.apple_sdk_11_0.callPackage ../applications/networking/instant-messengers/signalbackup-tools { };
> +  signalbackup-tools = callPackage ../applications/networking/instant-messengers/signalbackup-tools {
> +    stdenv = if (stdenv.isDarwin && stdenv.isx86_64) then darwin.apple_sdk_11_0.clang14Stdenv else stdenv;

I don't think we should use a different version of Clang on different Darwin architectures. Clang 14 was being using since it was required for Darwin builds. If it isn't required on `aarch64-darwin` is shouldn't be required on `x86_64-darwin`.

Also, I don't love having this logic in `all-packages.nix`. I think it makes the package much harder to reason about.
