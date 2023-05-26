From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: use system botan
Date: Fri, 26 May 2023 19:13:55 +0000
Message-ID: <234220.rc1207224885@nixpkgs.nixlore.dev>
In-Reply-To: <234220.patch.14df2b8df8fc@nixpkgs.nixlore.dev>
References: <234220@nixpkgs.nixlore.dev> <234220.patch.14df2b8df8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234220#discussion_r1207224885
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -38,8 +39,20 @@ stdenv.mkDerivation {
> [...]
> +    substituteInPlace ./libraries/botan/botan.pri \
> +      --replace "PKGCONFIG += botan-2" ""
> +  '';
> +
> +  qmakeFlags = [
> +    "USE_SYSTEM_BOTAN=1"
> +    "INCLUDEPATH+=${botan2}/include/botan-2"
> +    "LIBS+=${botan2}/lib/libbotan-2.so"

```suggestion
    "LIBS+=${botan2}/lib/libbotan-2${stdenv.hostPlatform.extensions.sharedLibrary}"
```
