From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp4v2: 2.0.0 -> 4.1.3
Date: Wed, 24 Jun 2020 06:33:46 +0000
Message-ID: <91159.rc444674065@nixpkgs.nixlore.dev>
In-Reply-To: <91159.patch.c281c84a1e19@nixpkgs.nixlore.dev>
References: <91159@nixpkgs.nixlore.dev> <91159.patch.c281c84a1e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91159#discussion_r444674065
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mp4v2/default.nix b/pkgs/development/libraries/mp4v2/default.nix
> @@ -1,39 +1,39 @@
> [...]
>    patches = [
>      (fetchurl {
> -      name = "gcc-7.patch";
> -      url = "https://src.fedoraproject.org/cgit/rpms/libmp4v2.git/plain/"
> -          + "0004-Fix-GCC7-build.patch?id=d7aeedabb";
> +      # 2020-06-19: NOTE: # Fix build with C++11
> +      # Close when https://github.com/TechSmith/mp4v2/pull/36 merged/closed.
> +      url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/libmp4v2-c++11.patch?h=packages/libmp4v2";

Since that refers to `trunk`, the contents of the file could change. Add a git SHA. Something like the following should work:

```suggestion
      url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/libmp4v2-c++11.patch?id=203f5a72bc97ffe089b424c47b07dd9eaea35713";
```
