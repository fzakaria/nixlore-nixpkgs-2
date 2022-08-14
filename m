From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sun, 14 Aug 2022 20:01:54 +0000
Message-ID: <186697.rc945336064@nixpkgs.nixlore.dev>
In-Reply-To: <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r945336064
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    description = "Open-source scientific and technical publishing system built on Pandoc. ";
> +    longDescription = ''
> +        Quarto is an open-source scientific and technical publishing system built on Pandoc.
> +        Quarto documents are authored using markdown, an easy to write plain text format.
> +    '';
> +    homepage = "https://quarto.org/";
> +    changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${finalAttrs.version}";
> +    license = licenses.gpl2;

I see that there are `.wasm` files, and that you haven't replaced all the native executables (such as `dart-sass`).
```suggestion
    license = licenses.gpl2;
    sourceProvenance = with sourceTypes; [ binaryNativeCode binaryBytecode ];
```
