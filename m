From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: add patches to fix CVE-2018-25032
Date: Sat, 26 Mar 2022 09:01:32 +0000
Message-ID: <165642.rc835740893@nixpkgs.nixlore.dev>
In-Reply-To: <165642.patch.a084137fac5a@nixpkgs.nixlore.dev>
References: <165642@nixpkgs.nixlore.dev> <165642.patch.a084137fac5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165642#discussion_r835740893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -33,7 +33,14 @@ stdenv.mkDerivation (rec {
> [...]
>    };
>  
> -  patches = lib.optional stdenv.hostPlatform.isCygwin ./disable-cygwin-widechar.patch;
> +  patches = [
> +      # https://www.openwall.com/lists/oss-security/2022/03/24/1
> +      # https://github.com/madler/zlib/compare/e99813dbfe9a09e33d42e8da9e550a0c4b7ff734...4346a16853e19b45787ce933666026903fb8f3f8
> +    ./0001-Fix-a-bug-that-can-crash-deflate-on-some-input-when-.patch
> +    ./0002-Assure-that-the-number-of-bits-for-deflatePrime-is-v.patch

```suggestion
      # https://github.com/madler/zlib/commit/5c44459c3b28a9bd3283aaceab7c615f8020c531
    ./CVE-2018-25032-1.patch
    # https://github.com/madler/zlib/commit/4346a16853e19b45787ce933666026903fb8f3f8
    ./CVE-2018-25032-2.patch
```
