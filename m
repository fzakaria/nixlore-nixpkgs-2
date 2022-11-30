From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: change substituteInPlace invocation to an aligning patch
Date: Wed, 30 Nov 2022 02:25:58 +0000
Message-ID: <203642.rc1035467032@nixpkgs.nixlore.dev>
In-Reply-To: <203642.rc1035459328@nixpkgs.nixlore.dev>
References: <203642@nixpkgs.nixlore.dev> <203642.rc1035459328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203642#discussion_r1035467032
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,7 +67,29 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
> [...]
> -  patches = patches fetchpatch;
> +  patches = patches fetchpatch ++
> +            lib.optionals nativeComp
> +              [
> +                (substituteAll {
> +                  src = let majorVersionStr = lib.versions.major version;
> +                        in
> +                          if lib.versionOlder version "29" || (lib.stringLength majorVersionStr == 8 && lib.versionOlder version < "20221003")

I removed the `<`.

`srcRepo` is `true` by default, even without the overlay, and I don't see anyone overriding it to `false` in nixpkgs, so I don't think checking using `srcRepo` is what we want.
