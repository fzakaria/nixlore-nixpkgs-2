From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2: init at unstable 2021-11-30
Date: Sun, 14 Nov 2021 23:31:57 +0000
Message-ID: <124000.rc748928566@nixpkgs.nixlore.dev>
In-Reply-To: <124000@nixpkgs.nixlore.dev>
References: <124000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124000#discussion_r748928566
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/default.nix b/pkgs/development/compilers/open-watcom/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  # passthru.tests = {
> +  #   simple = runCommand "${pname}-test-native" {} ''
> +  #     export WATCOM=${open-watcom-v2}
> +  #     export PATH=$[lib.strings.concatMapStringsSep ":" (dir: "$WATCOM/$[dir]") bindirs]:$PATH
> +  #     export INCLUDE=$WATCOM/${lib.optionalString (!stdenv.hostPlatform.isWindows) "l"}h

This test worked, but it had to emulate what the wrapper is supposed to be doing envvar-wise. Is it possible to move these kinds of tests into the wrapper instead so they can be reused when I eventually migrate `open-watcom-bin` to it / replace `open-watcom-bin` with a source-built `open-watcom-1_9`? Since using these tests requires me to add the derivation into its own inputs I was struggling with understanding how that might be done. Or should I continue to emulate the wrapper here?
