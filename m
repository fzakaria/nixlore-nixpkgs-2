From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colloid: init at 2022-05-15
Date: Mon, 28 Aug 2023 04:40:00 +0000
Message-ID: <173069.rc1306898915@nixpkgs.nixlore.dev>
In-Reply-To: <173069.patch.492df93ca74f@nixpkgs.nixlore.dev>
References: <173069@nixpkgs.nixlore.dev> <173069.patch.492df93ca74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173069#discussion_r1306898915
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colloid/default.nix b/pkgs/data/themes/colloid/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    HOME=./tmp
> +    bash install.sh -d $out/share/themes -t all ${lib.optionalString (tweaks != []) "--tweaks " + builtins.toString tweaks}
> +    runHook postInstall
> +  '';

`bash` is already the shell in use: https://nixos.org/manual/nixpkgs/unstable/#sec-tools-of-stdenv.
`patchShebangs` is also run on this file.

```suggestion
  installPhase = let
    tweakString = lib.optionalString (builtins.length tweaks > 0) "--tweaks ${builtins.toString tweaks}";
  in ''
    runHook preInstall
    HOME=./tmp
    ./install.sh -d $out/share/themes -t all ${tweakString}
    runHook postInstall
  '';
```
