From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wezterm: fix build against rust 1.67, remove outdated checkFlags
Date: Sun, 19 Feb 2023 14:05:23 +0000
Message-ID: <216973.rc1111243461@nixpkgs.nixlore.dev>
In-Reply-To: <216973.rc1111239899@nixpkgs.nixlore.dev>
References: <216973@nixpkgs.nixlore.dev> <216973.rc1111239899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216973#discussion_r1111243461
X-GitHub-Login: figsoda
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

> OfBorg has never actually ran these tests. It times out with firefox and thunderbird but usually the information is still useful

for example in https://github.com/NixOS/nixpkgs/pull/215530, IIUC this log means thunderbird and firefox are the only two derivations failed in `rustc.passthru.tests`

> error: build of '/nix/store/1zgrh3nwhjs4v2ssn8rzlcny08f177aj-firefox-109.0.1.drv', '/nix/store/vdvr7x4drs1p46h8b9hkn1kirmgzmwyk-thunderbird-102.7.2.drv' failed
