From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: mesonFlags: specify more targetPrefix'd binaries
Date: Fri, 29 Jul 2022 04:12:11 +0000
Message-ID: <183507.rc932851250@nixpkgs.nixlore.dev>
In-Reply-To: <183507.rc932734394@nixpkgs.nixlore.dev>
References: <183507@nixpkgs.nixlore.dev> <183507.rc932734394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183507#discussion_r932851250
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -394,6 +394,20 @@ else let
>  
>              [binaries]
>              llvm-config = 'llvm-config-native'
> +
> +            ${lib.optionalString (stdenv.cc ? bintools && stdenv.cc.bintools.targetPrefix != "") ''

Not really, I just wanted to keep the meson file small but on second thought it's better to keep the behavior the same.
