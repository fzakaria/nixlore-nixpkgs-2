From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 22 May 2022 14:10:24 +0000
Message-ID: <120479.rc878874000@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc636041526@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc636041526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r878874000
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  postPatch =''
> +    substituteInPlace tests/test_earcut.py --replace \
> +    "pytest.raises(ValueError, message=\"Expecting ValueError\")" \
> +    "pytest.raises(ValueError)"
> +  '';
> +
> +  buildInputs = [ pybind11 ];

It doesn't look like this was adressed (Another reviewer asked for it to be moved to `nativeBuildInputs`).
