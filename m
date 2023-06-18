From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueprint-compiler: 0.6.0 -> 0.8.1
Date: Sun, 18 Jun 2023 19:18:13 +0000
Message-ID: <238303.rc1233362746@nixpkgs.nixlore.dev>
In-Reply-To: <238303.patch.74d8cf6138d4@nixpkgs.nixlore.dev>
References: <238303@nixpkgs.nixlore.dev> <238303.patch.74d8cf6138d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238303#discussion_r1233362746
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -36,9 +44,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  env = {
> +    # Fontconfig error: Cannot load default config file: No such file: (null)
> +    FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
> +  };
> +
> +  # Fontconfig error: No writable cache directories

Please move the comment next to the export so that it does not get detached when more stuff is added.
