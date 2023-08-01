From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 09:32:37 +0000
Message-ID: <245509.rc1280357776@nixpkgs.nixlore.dev>
In-Reply-To: <245509.patch.4bd44a0c8239@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.patch.4bd44a0c8239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1280357776
X-GitHub-Login: FRidh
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

What is the reason destdir is set here to $out instead of prefix?
