From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2: init at unstable 2021-11-30
Date: Wed, 01 Dec 2021 00:04:16 +0000
Message-ID: <124000.rc759754579@nixpkgs.nixlore.dev>
In-Reply-To: <124000.rc748928566@nixpkgs.nixlore.dev>
References: <124000@nixpkgs.nixlore.dev> <124000.rc748928566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124000#discussion_r759754579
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

Got tests figured out.
