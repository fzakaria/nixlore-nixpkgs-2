From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Sat, 23 Oct 2021 08:37:59 +0000
Message-ID: <142371.rc734943381@nixpkgs.nixlore.dev>
In-Reply-To: <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r734943381
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    sha256 = "sha256-aAu3BrGcz3FyLLlt4f87EeAbmZ3W20p/oSn5syHdvbM=";
> +  };
> +  nativeBuildInputs = [ makeWrapper ];
> +  installPhase = ''
> +
> +    install -Dm755 -t "$out/bin" quickemu quickget macrecovery
> +
> +    wrapProgram $out/bin/quickget --prefix PATH : "${lib.makeBinPath [

I would define a constant at the top and use that, instead of repeating this long list three times.
Like this
```nix
let
  runtimePaths = [ qemu gnugrep ... ];
in
 stdenv.mkDerivation {
    ...
  }
```
