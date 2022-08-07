From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nsxiv:_29_=E2=86=92_30,_fix_build_on_darwin?=
Date: Sun, 07 Aug 2022 20:37:37 +0000
Message-ID: <185514.rc939719435@nixpkgs.nixlore.dev>
In-Reply-To: <185514.patch.3da0342d6dab@nixpkgs.nixlore.dev>
References: <185514@nixpkgs.nixlore.dev> <185514.patch.3da0342d6dab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185514#discussion_r939719435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nsxiv/default.nix b/pkgs/applications/graphics/nsxiv/default.nix
> @@ -1,43 +1,58 @@
> [...]
> -    hash = "sha256-JUF2cF6QeAXk6G76uMu3reaMgxp2RcqHDbamkNufwqE=";
> +    hash = "sha256-swzTdQ6ow1At4bKRORqz6fb0Ej92yU9rlI/OgcinPu4=";
>    };
>  
> +  patches = [
> +    # Fix build failure when _SC_PHYS_PAGES is not defined
> +    (fetchpatch {
> +      url = "https://codeberg.org/nsxiv/nsxiv/pulls/355.patch";

```suggestion
      url = "https://codeberg.org/nsxiv/nsxiv/commit/1a50bff9f300f84e93a6e7035657e6029e7e8183.patch";
```
