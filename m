From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sat, 10 Sep 2022 16:58:54 +0000
Message-ID: <186697.rc967677658@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc945725101@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc945725101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r967677658
X-GitHub-Login: sepiabrown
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

```suggestion
      wrapProgram $out/bin/quarto --prefix PATH : ${lib.makeBinPath [ deno ]};
      wrapProgram $out/bin/quarto --prefix QUARTO_PANDOC : ${lib.makeBinPath [ pandoc ]}/pandoc;
      wrapProgram $out/bin/quarto --prefix QUARTO_ESBUILD : ${lib.makeBinPath [ esbuild ]}/esbuild;
      wrapProgram $out/bin/quarto --prefix QUARTO_DART_SASS : ${lib.makeBinPath [ nodePackages.sass ]}/sass;
```
