From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptopp: run configure.sh before make
Date: Mon, 01 Mar 2021 10:03:44 +0000
Message-ID: <114707.rc584583290@nixpkgs.nixlore.dev>
In-Reply-To: <114707.patch.2f00f46269b4@nixpkgs.nixlore.dev>
References: <114707@nixpkgs.nixlore.dev> <114707.patch.2f00f46269b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114707#discussion_r584583290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crypto++/default.nix b/pkgs/development/libraries/crypto++/default.nix
> @@ -21,6 +21,16 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace "ZOPT = -O0" "ZOPT ="
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    sh TestScripts/configure.sh
> +    runHook postConfigure
>    '';

```suggestion
  preConfigure = ''
    sh TestScripts/configure.sh
  '';
```

Can we do this instead?
