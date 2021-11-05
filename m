From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeflate: register static build as test (ref: #144207)
Date: Fri, 05 Nov 2021 13:01:39 +0000
Message-ID: <144438.rc743641425@nixpkgs.nixlore.dev>
In-Reply-To: <144438.patch.fd2eefbd8629@nixpkgs.nixlore.dev>
References: <144438@nixpkgs.nixlore.dev> <144438.patch.fd2eefbd8629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144438#discussion_r743641425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeflate/default.nix b/pkgs/development/libraries/libdeflate/default.nix
> @@ -1,6 +1,19 @@
> [...]
> -stdenv.mkDerivation rec {
> +let
> +  # Do it this way to prevent massive rebuild of reverse-dependencies
> +  # of dynamic version. Should be inlined on next version update..
> +  staticArgs = {
> +    patches = [
> +      (fetchpatch {
> +        url = "https://github.com/ebiggers/libdeflate/pull/137.diff";

```suggestion
        url = "https://github.com/ebiggers/libdeflate/commit/ee4d18872bfe09a32cfd031c716b9069a04a50a0.patch";
```
