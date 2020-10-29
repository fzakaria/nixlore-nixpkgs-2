From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmg: init at j27m
Date: Thu, 29 Oct 2020 13:26:18 +0000
Message-ID: <101868.rc514255867@nixpkgs.nixlore.dev>
In-Reply-To: <101868.patch.8b91055223c7@nixpkgs.nixlore.dev>
References: <101868@nixpkgs.nixlore.dev> <101868.patch.8b91055223c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101868#discussion_r514255867
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fasmg/default.nix b/pkgs/development/compilers/fasmg/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    url = "https://flatassembler.net/fasmg.${version}.zip";
> +    sha256 = "0qmklb24n3r0my2risid8r61pi88gqrvm1c0xvyd0bp1ans6d7zd";
> +    stripRoot = false;
> +  };
> +
> +  buildPhase = with stdenv; let
> +    if64 = lib.optionalString isx86_64;
> +    fasmg-bin =

It would be a bit more clear:
```nix
  inherit (stdenv.hostPlatform) system;
  throwSystem = throw "Unsupported system: ${system}";

  fasm-bin = {
    x86_64-linux = "fasm.x64";
    x86_64-darwin = "source/macos/x64/fasm";
    x86-linux = "fasm";
    x86-darwin = "source/macos/fasm";
  }.${system} or throwSystem;
