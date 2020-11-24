From: "Mazurel" <Mazurel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qucs-s: init at 0.0.22
Date: Tue, 24 Nov 2020 18:36:27 +0000
Message-ID: <104756.rc529795784@nixpkgs.nixlore.dev>
In-Reply-To: <104756.rc529565321@nixpkgs.nixlore.dev>
References: <104756@nixpkgs.nixlore.dev> <104756.rc529565321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104756#discussion_r529795784
X-GitHub-Login: Mazurel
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

Very interesting, thanks for letting me know
