From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycmarkgfm: init at v1.0.1
Date: Tue, 27 Oct 2020 22:49:04 +0000
Message-ID: <101672.rc513078172@nixpkgs.nixlore.dev>
In-Reply-To: <101672.rc511866267@nixpkgs.nixlore.dev>
References: <101672@nixpkgs.nixlore.dev> <101672.rc511866267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101672#discussion_r513078172
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycmarkgfm/default.nix b/pkgs/development/python-modules/pycmarkgfm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/zopieux/pycmarkgfm";
> +    description = "Bindings to GitHub's Flavored Markdown (cmark-gfm), with enhanced support for task lists";
> +    license = licenses.gpl3Plus;

While being a Python module, this package includes a native library that explicitly doesn't build on Windows. Added linux and darwin as per [this manual example](https://nixos.org/manual/nixpkgs/stable/#ssec-go-modules). Please reopen if needed.
