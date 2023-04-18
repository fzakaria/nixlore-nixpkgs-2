From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.27.1 -> 0.28.1
Date: Tue, 18 Apr 2023 15:18:11 +0000
Message-ID: <226297.rc1170197006@nixpkgs.nixlore.dev>
In-Reply-To: <226297.patch.eebc4d88645b@nixpkgs.nixlore.dev>
References: <226297@nixpkgs.nixlore.dev> <226297.patch.eebc4d88645b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226297#discussion_r1170197006
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -161,6 +161,8 @@ buildPythonApplication rec {
>        --replace test_ssh_connection_data dont_test_ssh_connection_data
>      substituteInPlace kitty_tests/fonts.py \
>        --replace 'class Rendering(BaseTest)' 'class Rendering'
> +    # theme collection test starts an http server
> +    rm tools/themes/collection_test.go
>    '';

```suggestion
   '' + lib.optionalString stdenv.isDarwin ''
    # theme collection test starts an http server
    rm tools/themes/collection_test.go
  '';
```
