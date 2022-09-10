From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sat, 10 Sep 2022 17:38:58 +0000
Message-ID: <186697.rc967682557@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc945725101@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc945725101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r967682557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  patches = [
> +      ./fix-deno-path.patch
> +  ];
> +
> +  preFixup = ''
> +      wrapProgram $out/bin/quarto --prefix PATH : ${lib.makeBinPath [ deno ]};

The above suggestion is wrong because it quadruple wraps the program and we can set all of this in one wrapProgram call since it accepts multiple prefix's
