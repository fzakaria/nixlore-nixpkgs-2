From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qucs-s: init at 0.0.22
Date: Tue, 24 Nov 2020 13:59:37 +0000
Message-ID: <104756.rc529565321@nixpkgs.nixlore.dev>
In-Reply-To: <104756.patch.880974a84d4e@nixpkgs.nixlore.dev>
References: <104756@nixpkgs.nixlore.dev> <104756.patch.880974a84d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104756#discussion_r529565321
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ flex bison qt4 libX11 gperf adms ] ++ kernels;
> +
> +  preConfigure = ''
> +    # Make custom kernels avaible from qucs-s
> +    gappsWrapperArgs+=(--prefix PATH ":" ${lib.makeBinPath kernels})
> +  '';
> +
> +  enableParallelBuilding = true;

You don't need it, cmake hook enables parallel building by default, see https://github.com/NixOS/nixpkgs/blob/04150a003ea363f8e365bab1d1b3cae721e3fe2f/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L127-L130
