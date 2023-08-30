From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 18:47:23 +0000
Message-ID: <252244.rc1310686281@nixpkgs.nixlore.dev>
In-Reply-To: <252244.rc1310447584@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.rc1310447584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1310686281
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -3,14 +3,14 @@
>  lib.makeScope pkgs.newScope (self:
>    let
>      gconf = pkgs.gnome2.GConf;
> -    inherit (self) callPackage;
> +    inherit (pkgs.darwin.apple_sdk_11_0) callPackage;

> Use `darwin.apple_sdk_11_0.callPackage` on `all-packages.nix` instead.

Sorry, can you clarify what this means? Something like this?

```suggestion
    callPackage = pkgs.darwin.apple_sdk_11_0.callPackage;
```
