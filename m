From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reg: Fix aarch64-darwin build
Date: Tue, 13 Dec 2022 20:08:51 +0000
Message-ID: <205948.rc1047682723@nixpkgs.nixlore.dev>
In-Reply-To: <205948.patch.2c78bbbbb45e@nixpkgs.nixlore.dev>
References: <205948@nixpkgs.nixlore.dev> <205948.patch.2c78bbbbb45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205948#discussion_r1047682723
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/reg/default.nix b/pkgs/tools/virtualization/reg/default.nix
> @@ -14,6 +16,14 @@ buildGoModule rec {
> [...]
>    };
>  
> +  patches = lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [
> +    (fetchpatch {
> +      name = "fix-aarch64-darwin.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/genuinetools/reg/pull/218.patch";
> +      hash = "sha256-mSahDRcGYD1RWiK0FhmeXUMWm9SorFrTKPn4QxdQL0U=";
> +    })

Could we fetch the commits from your PR directly. This way, it doesn't reference the pull request itself, which can change over time:

```
  patches = [
    # https://github.com/genuinetools/reg/pull/218
    (fetchpatch {
      name = "update-x-sys-for-go-1.18-on-aarch64-darwin.patch";
      url = "https://github.com/genuinetools/reg/commit/f37b04ad8be47f1e68ef9b2c5906324d7096231e.patch";
      hash = "sha256-wmBjPdrpNpxx//I+d+k8DNR11TmyXxb84vXR/MrYHKA=";
    })
    (fetchpatch {
      name = "update-vendored-dependencies.patch";
      url = "https://github.com/genuinetools/reg/commit/8bb04bc3fd41c089716e65ee905c6feac8bda5a0.patch";
      hash = "sha256-5nZaayy0xu7sOJHVCp6AotINiF7vXk2Jic8SR8ZrH/g=";
    })
  ];
