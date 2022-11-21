From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 21 Nov 2022 11:27:59 +0000
Message-ID: <195606.rc1027896560@nixpkgs.nixlore.dev>
In-Reply-To: <195606.rc1027369293@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.rc1027369293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1027896560
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -98,21 +100,37 @@ let
> [...]
>          (fetchpatch {
>            url = "https://github.com/crystal-lang/crystal/pull/11399.patch";
>            sha256 = "sha256-CjNpkQQ2UREADmlyLUt7zbhjXf0rTjFhNbFYLwJKkc8=";
>          })
> +      ] ++ lib.optionals (lib.versionAtLeast version "1.3.0" && lib.versionOlder version "1.6.0") [
> +        # needed for #12601 to get applied successfully
> +        (fetchpatch {
> +          url = "https://github.com/crystal-lang/crystal/commit/bf4009dacbf67a63a1cbaffddbdc99549bb70a03.patch";

Ah, okay that explains it then.

Not sure if all this backporting of fixes is really worth it, though. FFI bindings are only used for the interpreter, which is still only an experimental feature. That's why these fixes are not backported in upstream.

I'd recommend to just disable the interpreter (and FFI specs) in releases prior to 1.6.2. Even at this point the interpreter is known to have bugs.
