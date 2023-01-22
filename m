From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coost: init at 3.0.0
Date: Sun, 22 Jan 2023 08:40:00 +0000
Message-ID: <212043.rc1083412426@nixpkgs.nixlore.dev>
In-Reply-To: <212043.rc1083408129@nixpkgs.nixlore.dev>
References: <212043@nixpkgs.nixlore.dev> <212043.rc1083408129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212043#discussion_r1083412426
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/coost/default.nix b/pkgs/development/libraries/coost/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-qpJh1yl0lYYszNHGo5Jkbzal2hnVzg7UUxiyg/Grva8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace cmake/coost.pc.in \
> +      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \

I think there is no guarantee that `CMAKE_INSTALL_LIBDIR` is not an absolute path, and using `CMAKE_INSTALL_FULL_LIBDIR` is the better choice even for other distributions.
