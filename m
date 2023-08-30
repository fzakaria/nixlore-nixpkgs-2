From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 05:06:49 +0000
Message-ID: <252244.rc1309664273@nixpkgs.nixlore.dev>
In-Reply-To: <252244.patch.685ad962ca44@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.patch.685ad962ca44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1309664273
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -299,6 +303,8 @@ mkDerivation (finalAttrs: (lib.optionalAttrs withNativeCompilation {
>      GSS
>      ImageCaptureCore
>      ImageIO
> +  ] ++ lib.optionals withUniformTypeIdentifiers [
> +    UniformTypeIdentifiers

Is `lib.optionals` good here or would `lib.optional` be better?
