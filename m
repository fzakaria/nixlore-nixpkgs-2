From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-parse: init at 1.2.0
Date: Thu, 24 Dec 2020 08:44:33 +0000
Message-ID: <107506.rc548450899@nixpkgs.nixlore.dev>
In-Reply-To: <107506.patch.047e73534dbd@nixpkgs.nixlore.dev>
References: <107506@nixpkgs.nixlore.dev> <107506.patch.047e73534dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107506#discussion_r548450899
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pe-parse/default.nix b/pkgs/development/libraries/pe-parse/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  doCheck = true;
> +  checkPhase =
> +    let var = if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
> +    in ''
> +      export ${var}=./pe-parser-library
> +      dump-pe/dump-pe ../test/assets/example.exe
> +    '';

Becomes a bit simpler as an installCheck:
```suggestion
  doInstallCheck = true;
  installCheckPhase = ''
    $bin/bin/dump-pe ../test/assets/example.exe
  '';
```
