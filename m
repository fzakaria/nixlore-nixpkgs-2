From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flasm: init at 1.64
Date: Tue, 27 Oct 2020 15:29:54 +0000
Message-ID: <101828.rc512792476@nixpkgs.nixlore.dev>
In-Reply-To: <101828.rc512782032@nixpkgs.nixlore.dev>
References: <101828@nixpkgs.nixlore.dev> <101828.rc512782032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101828#discussion_r512792476
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flasm/default.nix b/pkgs/development/compilers/flasm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  # Make build reproducible
> +  patchPhase = ''
> +    substituteInPlace flasm.c --replace 'printf("\nFlasm %s build %s", FLASM_VERSION, __DATE__);' 'printf("\nFlasm %s", FLASM_VERSION);'
> +  '';
> +
> +  makeFlags = [ "CC=cc" ];

This is needed for darwin build
