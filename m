From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Sat, 21 Oct 2023 17:56:50 +0000
Message-ID: <259224.rc1367774777@nixpkgs.nixlore.dev>
In-Reply-To: <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev> <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#discussion_r1367774777
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    rm -r $out/bin/*
> +
> +    makeWrapper ${python3Packages.python.interpreter} $out/bin/onedrivegui \
> +      --prefix PATH : ${lib.makeBinPath [ onedrive ]} \
> +      --prefix PYTHONPATH : ${python3Packages.makePythonPath (propagatedBuildInputs ++ [(placeholder "out")])} \
> +      --add-flags $out/lib/${python3Packages.python.libPrefix}/site-packages/OneDriveGUI.py
> +  '';
> +

please add a `pythonImportsCheck`
