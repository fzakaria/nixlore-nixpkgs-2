From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: bump min version for musl to 11+
Date: Sun, 17 Oct 2021 15:12:27 +0000
Message-ID: <141978.rc730430849@nixpkgs.nixlore.dev>
In-Reply-To: <141978.patch.502620fdf42d@nixpkgs.nixlore.dev>
References: <141978@nixpkgs.nixlore.dev> <141978.patch.502620fdf42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141978#discussion_r730430849
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12265,7 +12265,9 @@ with pkgs;
>        /**/ if platform.isDarwin then (if platform.isAarch64 then 11 else 7)
>        else if platform.isFreeBSD then 7
>        else if platform.isAndroid then 12
> -      else if platform.isLinux then (if platform.isRiscV then 11 else 7)
> +      else if platform.isLinux && platform.isRiscV then 11
> +      else if platform.isLinux && platform.isMusl then 11
> +      else if platform.isLinux then 7

```suggestion
      else if platform.isLinux then
        /**/ if platform.isRiscV then 11
        else if platform.isMusl then 11
        else 7
```
