From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 09:48:33 +0000
Message-ID: <245509.rc1280381367@nixpkgs.nixlore.dev>
In-Reply-To: <245509.rc1280357776@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.rc1280357776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1280381367
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrap/build/default.nix b/pkgs/development/python-modules/bootstrap/build/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      PYTHONPATH="${installer}/${python.sitePackages}" \
> +          ${python.interpreter} -m installer \
> +              --destdir "$out" --prefix "" dist/*.whl

Great catch! This has been fixed in the latest version. I didn't know what the difference was, but it turns out there is an observable difference in the RECORD file, and using prefix is correct.
