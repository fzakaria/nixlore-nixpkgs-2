From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 22 Oct 2021 17:14:02 +0000
Message-ID: <126411.rc734715478@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.b1122c283de0@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.b1122c283de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r734715478
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix
> @@ -3,6 +3,11 @@
>  appleDerivation' stdenvNoCC {
>    nativeBuildInputs = [ ed unifdef ];
>  
> +  patches = [
> +    ./0001-Define-TARGET_OS_EMBEDDED-in-stdlib-if-not-defined.patch
> +    ./0002-Define-TARGET_OS_EMBEDDED-in-stdio-if-not-defined.patch

These patches both do the same thing — would it be clearer to combine them?
