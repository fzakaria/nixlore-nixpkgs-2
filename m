From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: v35 -> v39
Date: Sat, 08 Jul 2023 06:54:12 +0000
Message-ID: <242131.rc1257101183@nixpkgs.nixlore.dev>
In-Reply-To: <242131.patch.bf9706450b12@nixpkgs.nixlore.dev>
References: <242131@nixpkgs.nixlore.dev> <242131.patch.bf9706450b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242131#discussion_r1257101183
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
> @@ -1,76 +1,104 @@
> [...]
> -
> -  wafConfigureFlags = with lib; [
> -      "--enable-modules=${concatStringsSep "," modules}"
> -      "--with-python=${pythonEnv.interpreter}"
> -  ]
> -  ++ optional (build_profile != null) "--build-profile=${build_profile}"
> -  ++ optional withExamples " --enable-examples "
> -  ++ optional doCheck " --enable-tests "

Are ns-3 tests still executed in case doCheck is at true, since the --enable-tests part seems absent ?
