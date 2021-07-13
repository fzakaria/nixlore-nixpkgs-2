From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.kimageformats: fix CVE-2021-36083
Date: Tue, 13 Jul 2021 21:50:31 +0000
Message-ID: <130115.rc669134400@nixpkgs.nixlore.dev>
In-Reply-To: <130115.patch.816bfbffb1e5@nixpkgs.nixlore.dev>
References: <130115@nixpkgs.nixlore.dev> <130115.patch.816bfbffb1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130115#discussion_r669134400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kimageformats.nix b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
> @@ -15,10 +15,19 @@ mkDerivation {
> [...]
>  
>    nativeBuildInputs = [ extra-cmake-modules ];
>    buildInputs = [ karchive openexr libavif qtbase ];
>    outputs = [ "out" ]; # plugins only
>    CXXFLAGS = "-I${getDev ilmbase}/include/OpenEXR";
> +
> +  meta = with lib; {
> +    broken = lib.versionOlder qtbase.version "5.14";

```suggestion
    broken = versionOlder qtbase.version "5.14";
```
