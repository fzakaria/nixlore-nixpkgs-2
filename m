From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.invocations: 2.6.0 -> 3.0.1
Date: Mon, 17 Apr 2023 21:43:40 +0000
Message-ID: <226713.rc1169293867@nixpkgs.nixlore.dev>
In-Reply-To: <226713@nixpkgs.nixlore.dev>
References: <226713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226713#discussion_r1169293867
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylacrosse/default.nix b/pkgs/development/python-modules/pylacrosse/default.nix
> @@ -5,28 +5,41 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "version = version," "version = '${version}',"
> +  '';
> +
> +  propagatedBuildInputs = [
> +    pyserial
> +  ];

why is this necessary? it looks as though it was not previously required for the same version of pylacrosse
