From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warp-lang: init at 0.2.0
Date: Fri, 06 May 2022 23:15:34 +0000
Message-ID: <171873.rc867261974@nixpkgs.nixlore.dev>
In-Reply-To: <171873.rc867251639@nixpkgs.nixlore.dev>
References: <171873@nixpkgs.nixlore.dev> <171873.rc867251639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171873#discussion_r867261974
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-htcUS/qPqL2eyT7c+rnE/SQPR7mAVwf/F2OlDtJVMs8=";
> +  };
> +
> +  propagatedBuildInputs = [ cudatoolkit numpy ];
> +  pythonImportsCheck = [ "warp" ];
> +
> +  # Needs CUDA device at runtime to run the tests
> +  doCheck = false;

Have you tried adding `stdenv.cc.cc.lib` into your `checkInputs` to see if it finds the lib?
