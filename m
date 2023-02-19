From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wezterm: fix build against rust 1.67, remove outdated checkFlags
Date: Sun, 19 Feb 2023 13:45:49 +0000
Message-ID: <216973.rc1111239899@nixpkgs.nixlore.dev>
In-Reply-To: <216973.patch.cc839e6b983c@nixpkgs.nixlore.dev>
References: <216973@nixpkgs.nixlore.dev> <216973.patch.cc839e6b983c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216973#discussion_r1111239899
X-GitHub-Login: winterqt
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

Admittedly not sure how I feel about adding ripgrep here, it's not like it's broken across multiple rustc updates like wezterm has. I suppose it can't hurt though, it'll get built either way after all. Just cautious about adding more to it.

Also, more importantly: OfBorg has never actually ran these tests (it's always timed out on all systems), so is there even a point to this? Also note that both Firefox and Thunderbird are in here, so either way, I doubt anyone is ever building `passthru.tests` when testing a rustc bump... maybe we just nuke it entirely?
