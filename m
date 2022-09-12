From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Mon, 12 Sep 2022 07:44:28 +0000
Message-ID: <178442.rc968082296@nixpkgs.nixlore.dev>
In-Reply-To: <178442.rc967853769@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.rc967853769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r968082296
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +    buildFlagsArray+=("FBC=$PWD/patched-fbc/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc")
> +  '';
> +
> +  installFlags = [
> +    "prefix=${placeholder "out"}"
> +  ];
> +
> +  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;

If that's the new recommended way of doing it then the manual should get updated.

https://nixos.org/manual/nixpkgs/unstable/#cross-testsuite-runs-host-code

![Bildschirmfoto von 2022-09-12 09-42-02](https://user-images.githubusercontent.com/23431373/189599209-51ad884e-8e9e-4e8d-9fac-2efdd9b5f62a.png)
