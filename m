From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 14:02:14 +0000
Message-ID: <252244.rc1310334791@nixpkgs.nixlore.dev>
In-Reply-To: <252244.rc1309663629@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.rc1309663629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1310334791
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -84,6 +84,7 @@
>  , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
>  , withToolkitScrollBars ? true
>  , withTreeSitter ? lib.versionAtLeast version "29"
> +, withUniformTypeIdentifiers ? variant == "macport" && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11"

> Would it be necessary to check `stdenv.isDarwin` here if we check `variant == "macport"`?

    variant == "macport" -> stdenv.isDarwin

> Also, does the line need to be wrapped, and if so, how would you wrap it?

It's fine.

> One more question: does this need some kind of `assert` guard to ensure that people don't accidentally turn it off when it's needed?

Nah, that's on them.

I don't really see a reason why this needs to be configurable though? If you're modifying the drv on this level, you're using overrideAttrs anyways. I'd just inline this.
