From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Tue, 31 Jan 2023 08:11:54 +0000
Message-ID: <212331.rc1091576574@nixpkgs.nixlore.dev>
In-Reply-To: <212331.patch.22ba026243ef@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.patch.22ba026243ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1091576574
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    sha256 = "sha256-ujKoUm2Btu25T7ZrSGqjRc3NR1qqsQU8OwHQDSx8grY=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    scikit-build-core
> +    distlib
> +    pyproject-metadata
> +    pathspec

I believe some of these are actually build-time only dependencies (scikit-build-core is one of them), and they should be moved to nativeBuildInputs.
