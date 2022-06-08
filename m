From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 01:53:10 +0000
Message-ID: <176464.rc891844766@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.944781be23e8@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.944781be23e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891844766
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -40,6 +42,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = [
> +    # prelink-rtld, which we use for cross returns 127 when it can't find a library.
> +    # https://git.busybox.net/buildroot/tree/package/gobject-introspection/0003-giscanner-ignore-error-return-codes-from-ldd-wrapper.patch
> +    ./giscanner-ignore-error-return-codes-from-ldd-wrapper.patch

i decided to inline the patch so i can easily update it if needed
