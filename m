From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigdigger: init at 0.3.0
Date: Fri, 07 Oct 2022 22:42:29 +0000
Message-ID: <195000.rc990537133@nixpkgs.nixlore.dev>
In-Reply-To: <195000.patch.49584052fedc@nixpkgs.nixlore.dev>
References: <195000@nixpkgs.nixlore.dev> <195000.patch.49584052fedc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195000#discussion_r990537133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/suscan/default.nix b/pkgs/applications/radio/suscan/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    soapysdr-with-plugins
> +    libxml2
> +    volk
> +  ];
> +
> +  preConfigure = ''
> +    sed -i 's/fftw3 >= 3.0/fftw3f >= 3.0/' suscan.pc.in;
> +  '';

```suggestion
  postPatch = ''
    sed -i 's/fftw3 >= 3.0/fftw3f >= 3.0/' suscan.pc.in
  '';

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    fftwSinglePrec
    libsndfile
    sigutils
    soapysdr-with-plugins
    libxml2
    volk
  ];

```
