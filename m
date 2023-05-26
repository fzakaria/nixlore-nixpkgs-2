From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: fix build with case-sensitive store on Darwin
Date: Fri, 26 May 2023 11:14:19 +0000
Message-ID: <234105.rc1206618205@nixpkgs.nixlore.dev>
In-Reply-To: <234105.patch.6f02d8f9d099@nixpkgs.nixlore.dev>
References: <234105@nixpkgs.nixlore.dev> <234105.patch.6f02d8f9d099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234105#discussion_r1206618205
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -26,6 +26,12 @@ python3.pkgs.buildPythonApplication rec {
>    };
>  
>    patches = [
> +    # Fix Meson tests that fail when the Nix store is case-sensitive APFS.
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/mesonbuild/meson/pull/11820.patch";

```suggestion
      url = "https://github.com/mesonbuild/meson/pull/11820.patch";
```
