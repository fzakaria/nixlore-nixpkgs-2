From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zesarux: init at 10.0
Date: Mon, 11 Oct 2021 19:48:16 +0000
Message-ID: <141281.rc726529907@nixpkgs.nixlore.dev>
In-Reply-To: <141281.patch.36f25f27ebef@nixpkgs.nixlore.dev>
References: <141281@nixpkgs.nixlore.dev> <141281.patch.36f25f27ebef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141281#discussion_r726529907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/zesarux/default.nix b/pkgs/misc/emulators/zesarux/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    patchShebangs ./configure *.sh
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    ./generate_install_sh.sh
> +    patchShebangs ./install.sh

Can this be done in an earlier phase?

Please move this to postPatch.
