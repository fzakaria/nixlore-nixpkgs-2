From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 25 Nov 2021 11:31:26 +0000
Message-ID: <141883.rc756808405@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.382348ae8957@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.382348ae8957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r756808405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix b/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # fix tests
> +    export HOME=/tmp
> +  '';
> +
> +  # use original name as alias
> +  postInstall = ''
> +    rm $out/bin/pro2cmake.py
> +    ln -s ${pname} $out/bin/pro2cmake.py

This should be cp or we reference the sources at runtime and cannot garbage collect them.
