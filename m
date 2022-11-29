From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: change substituteInPlace invocation to an aligning patch
Date: Tue, 29 Nov 2022 20:03:15 +0000
Message-ID: <203642.rc1035224159@nixpkgs.nixlore.dev>
In-Reply-To: <203642.rc1035168746@nixpkgs.nixlore.dev>
References: <203642@nixpkgs.nixlore.dev> <203642.rc1035168746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203642#discussion_r1035224159
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,7 +67,28 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
> [...]
> -  patches = patches fetchpatch;
> +  patches = patches fetchpatch ++
> +            lib.optional nativeComp
> +              (substituteAll {
> +                src = let majorVersionStr = lib.versions.major version;
> +                          majorVersionInt = lib.toInt majorVersionStr;
> +                      in
> +                        if majorVersionInt < 29 || (lib.stringLength majorVersionStr == 8 && majorVersionStr < "20221003")

OK, I am now using `versionOlder`. I think the `stringLength` check is still needed though.
