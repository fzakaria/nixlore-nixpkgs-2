From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Tue, 01 Nov 2022 15:11:04 +0000
Message-ID: <198093.rc1010547278@nixpkgs.nixlore.dev>
In-Reply-To: <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1010547278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,94 +1,105 @@
> [...]
> +    python3.pkgs.matplotlib
> +  ] ++ lib.optional useiv [
> +    xorg.libX11
> +    xorg.libX11.dev
> +    xorg.libXcomposite
> +    xorg.libXcomposite.dev
> +    xorg.libXext
> +    xorg.libXext.dev

libraries belong into buildInputs rather than nativeBuildInputs and only in exceptions into propagatedBuildInputs. If for example a shared object is linked against a library it goes into buildInputs. Python dependencies are a bit special and go into propagatedBuildInputs.
