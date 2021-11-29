From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-misc: init at 0.1.4
Date: Mon, 29 Nov 2021 03:19:21 +0000
Message-ID: <137464.rc758014144@nixpkgs.nixlore.dev>
In-Reply-To: <137464.rc750523247@nixpkgs.nixlore.dev>
References: <137464@nixpkgs.nixlore.dev> <137464.rc750523247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137464#discussion_r758014144
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "1h8lxyazvq3b2c8blj131zn8wkbzjb8ynpr2a7yaanblfsbzdv92";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pytest.ini --replace "--cov --cov-report=xml" ""
> +  '';
> +
> +  nativeBuildInputs = [ cython gfortran numpy ];

Just to clarify: would you prefer to see numpy removed from `nativeBuildInputs` and put in `propagatedBuildInputs` instead?
