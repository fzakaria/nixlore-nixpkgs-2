From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Mon, 15 Jul 2024 01:27:21 +0000
Message-ID: <220204.rc1677250169@nixpkgs.nixlore.dev>
In-Reply-To: <220204.patch.10af55134640@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev> <220204.patch.10af55134640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1677250169
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -129,7 +127,24 @@ let
>  
>      pos = builtins.unsafeGetAttrPos "version" args;
>  
> -    inherit patches;
> +    patches = patches ++ [
> +      (fetchpatch2 {
> +        name = "add-qemu-wrapper-support.patch";
> +        url = "https://github.com/buildroot/buildroot/raw/ecf060a2ff93626fb5fbe1c52b8d42b6ee0fbb5b/package/nodejs/nodejs-src/0001-add-qemu-wrapper-support.patch";

GitHub repository is a mirror, the official Git repository is at https://gitlab.com/buildroot.org/buildroot.
```suggestion
        url = "https://gitlab.com/buildroot.org/buildroot/-/raw/ecf060a2ff93626fb5fbe1c52b8d42b6ee0fbb5b/package/nodejs/nodejs-src/0001-add-qemu-wrapper-support.patch";
```
