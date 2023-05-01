From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-cli: 0.31.0 -> 0.32.2, enable (most) unittests
Date: Mon, 01 May 2023 19:26:30 +0000
Message-ID: <227880.rc1181823504@nixpkgs.nixlore.dev>
In-Reply-To: <227880.patch.51507a3f280d@nixpkgs.nixlore.dev>
References: <227880@nixpkgs.nixlore.dev> <227880.patch.51507a3f280d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227880#discussion_r1181823504
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-cli/default.nix b/pkgs/development/embedded/arduino/arduino-cli/default.nix
> @@ -1,27 +1,49 @@
> [...]
> +        "TestPlatformSearchSorting"
> +      ];
> +    in ''
> +      substituteInPlace Taskfile.yml \
> +        --replace "go test" "go test -p $NIX_BUILD_CORES -skip '(${lib.concatStringsSep "|" skipTests})'"
> +    '';
> +
> +    checkPhase = ''

Please add `runHook preCheck` and `postCheck`.
