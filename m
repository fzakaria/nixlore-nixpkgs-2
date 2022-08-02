From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kmymoney:_5.1.1_=E2=86=92_5.1.3?=
Date: Tue, 02 Aug 2022 16:20:24 +0000
Message-ID: <183973.rc935790399@nixpkgs.nixlore.dev>
In-Reply-To: <183973.rc935576017@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev> <183973.rc935576017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973#discussion_r935790399
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
> @@ -38,20 +39,20 @@ stdenv.mkDerivation rec {
> [...]
>      # Put it into buildInputs so that CMake can find it, even though we patch
>      # it into the interface later.
> -    python3Packages.weboob
> +    python3Packages.woob
>    ];
>  
> -  weboobPythonPath = [ python3Packages.weboob ];
> +  woobPythonPath = [ python3Packages.woob ];

Will `buildPythonPath "$woobPythonPath"` [in `postPatch`](https://github.com/NixOS/nixpkgs/pull/183973/files#diff-4004fbc3fdb7ac27f994a39aaf8785f18889895120945e21fb984e7e338afc59R48) keep working without that?
