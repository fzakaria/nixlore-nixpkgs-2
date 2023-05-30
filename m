From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpp-fcl, python3Packages.hpp-fcl: init at 2.3.3
Date: Tue, 30 May 2023 03:57:48 +0000
Message-ID: <232854.rc1209681848@nixpkgs.nixlore.dev>
In-Reply-To: <232854.patch.f3da1b7c97bc@nixpkgs.nixlore.dev>
References: <232854@nixpkgs.nixlore.dev> <232854.patch.f3da1b7c97bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232854#discussion_r1209681848
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hpp-fcl/default.nix b/pkgs/development/libraries/hpp-fcl/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    hash = "sha256-7MXQ5+S/lvaTBVGY2gTJ1nUegtf9cp7p0JLJ4oPJAUY=";
> +  };
> +
> +  patches = [
> +    # Fix unittest where nix env set `boost::archive::tmpdir()` to `/build` and trigger a path concatenation bug.
> +    (fetchpatch {
> +      name = "424.patch";
> +      url = "https://github.com/humanoid-path-planner/hpp-fcl/pull/424.patch";

```suggestion
      name = "tests-use-boost-filesystem.patch";
      url = "https://github.com/humanoid-path-planner/hpp-fcl/commit/7e8fde64a5d2c2412325f6cb5d78623bf2409176.patch";
```
