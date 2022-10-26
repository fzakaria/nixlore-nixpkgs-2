From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meerk40t: fix build on aarch64-darwin
Date: Wed, 26 Oct 2022 12:24:48 +0000
Message-ID: <197896.rc1005609030@nixpkgs.nixlore.dev>
In-Reply-To: <197896.patch.076d365c8022@nixpkgs.nixlore.dev>
References: <197896@nixpkgs.nixlore.dev> <197896.patch.076d365c8022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197896#discussion_r1005609030
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
> @@ -21,6 +21,11 @@ buildPythonPackage rec {
>      sha256 = "sha256-x1p9dWrbDtDreXdBuzOA4Za+ZC40y4xdEU7MGb9uUec=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace tests/test_02_dxf_graphics/test_215_dimension.py \
> +      --replace "dim.dxf.angle == 45" "math.isclose(dim.dxf.angle, 45)"
> +  '';

Let's not do that kind of patching downstream. Instead report the problem upstream and disable the test for the time being.
