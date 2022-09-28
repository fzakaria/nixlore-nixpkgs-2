From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cc-wrapper: generating compile_commands.json using cc-wrapper
Date: Wed, 28 Sep 2022 09:19:33 +0000
Message-ID: <192694.rc982161023@nixpkgs.nixlore.dev>
In-Reply-To: <192694.patch.192a47ffc975@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev> <192694.patch.192a47ffc975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694#discussion_r982161023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mini-compile-commands/default.nix b/pkgs/development/tools/mini-compile-commands/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +        license = licenses.gpl3;
> +        maintainers = with maintainers; [ danielbarter ];
> +        platforms = platforms.linux;
> +      };
> +
> +
> +    };
> +}

```suggestion
}:

rec {
  wrap = env:
    let
      hook = "ln -s ${package}/bin/post-wrapper-hook.sh $out/nix-support/post-wrapper-hook.sh\n";
    in
      env.override (old: {
        cc = old.cc.overrideAttrs (final: previous: {
          installPhase = previous.installPhase or "" + hook;
        });
        extraBuildInputs = old.extraBuildInputs or [] ++ [ package ];
      });

      package = stdenv.mkDerivation {
        pname = "mini_compile_commands";
        version = "0.1";

        src = fetchFromGitHub {
          owner = "danielbarter";
          repo = "mini_compile_commands";
          rev = "v${version}";
          sha256 = "0yDocHY4+DsakFXDnrCa/d4ZTGxjFCW68zB8F5GsRuo=";
        };

      installPhase = ''
        mkdir -p $out/bin
        export mini_compile_commands_client=$out/bin/mini_compile_commands_client.py
        for file in $(ls $src); do
          substituteAll $src/$file $out/bin/$file
          chmod +x $out/bin/$file
        done
      '';

      meta = with lib; {
        homepage = "https://github.com/danielbarter/mini_compile_commands";
        description = "Generate compile_commands.json using nixpkgs infrastructure";
        license = licenses.gpl3;
        maintainers = with maintainers; [ danielbarter ];
        platforms = platforms.linux;
      };
    };
}
```
