From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llfuse: disable tests on Darwin
Date: Fri, 26 Mar 2021 17:30:58 +0000
Message-ID: <117695.rc602473889@nixpkgs.nixlore.dev>
In-Reply-To: <117695.rc602458455@nixpkgs.nixlore.dev>
References: <117695@nixpkgs.nixlore.dev> <117695.rc602458455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117695#discussion_r602473889
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
> @@ -26,21 +26,19 @@ buildPythonPackage rec {
>    };
>  
>    nativeBuildInputs = [ cython pkg-config ];
> -
>    buildInputs = [ fuse ];
> -
>    propagatedBuildInputs = [ contextlib2 ];
> +  checkInputs = [ pytestCheckHook which ];

This was the precise location of the merge conflict. I should've checked the resulting diff more closely.
