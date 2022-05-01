From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycapnp: fix by moving pkgconfig back to buildInputs
Date: Sun, 01 May 2022 21:59:01 +0000
Message-ID: <171139.rc862526440@nixpkgs.nixlore.dev>
In-Reply-To: <171139.patch.2e5eb0d0501b@nixpkgs.nixlore.dev>
References: <171139@nixpkgs.nixlore.dev> <171139.patch.2e5eb0d0501b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171139#discussion_r862526440
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycapnp/default.nix b/pkgs/development/python-modules/pycapnp/default.nix
> @@ -20,9 +20,9 @@ buildPythonPackage rec {
>      sha256 = "1xi6df93ggkpmwckwbi356v7m32zv5qry8s45hvsps66dz438kmi";
>    };
>  
> -  nativeBuildInputs = [ cython pkgconfig ];
> +  nativeBuildInputs = [ cython ];
>  
> -  buildInputs = [ capnproto ];
> +  buildInputs = [ capnproto pkgconfig ];

Would you mind leaving a comment about why it should be in `buildInputs`?
