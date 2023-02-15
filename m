From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] posteid-seed-extractor: init at unstable-23-02-2022
Date: Wed, 15 Feb 2023 18:11:32 +0000
Message-ID: <216218.rc1107516557@nixpkgs.nixlore.dev>
In-Reply-To: <216218.rc1106998809@nixpkgs.nixlore.dev>
References: <216218@nixpkgs.nixlore.dev> <216218.rc1106998809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216218#discussion_r1107516557
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/posteid-seed-extractor/default.nix b/pkgs/tools/security/posteid-seed-extractor/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +   wrapt
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    cp ./extractor.py "$out/bin/"
> +    chmod +x "$out/bin/extractor.py"
> +    wrapPythonProgramsIn "$out/bin" "$pythonPath"

I've just discovered that `wrapPythonProgramsIn` nor `wrapPythonPrograms` are not needed, it automatically wraps it. Trying to enable it I had both `.posteid-seed-extractor-wrapped` and `..posteid-seed-extractor-wrapped-wrapped`.
