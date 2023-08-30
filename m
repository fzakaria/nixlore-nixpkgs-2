From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 19:28:02 +0000
Message-ID: <252244.rc1310726193@nixpkgs.nixlore.dev>
In-Reply-To: <252244.rc1310447584@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.rc1310447584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1310726193
X-GitHub-Login: Atemu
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

No, they meant to callPackage emacs' default.nix from all-packages using the newer SDK.

What you wrote is syntactically the same thing as before.
