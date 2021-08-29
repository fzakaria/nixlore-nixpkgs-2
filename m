From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Sun, 29 Aug 2021 15:59:44 +0000
Message-ID: <136103.rc698035960@nixpkgs.nixlore.dev>
In-Reply-To: <136103.patch.b3fd09e93b2b@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev> <136103.patch.b3fd09e93b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#discussion_r698035960
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchurl {
> +    url = "https://download.build2.org/${version}/build2-toolchain-${version}.tar.xz";
> +    sha256 = "01hmr5y8aa28qchwy9ci8x5q746flwxmlxarmy4w9zay9nmvryms";
> +  };
> +
> +  buildInputs = [ sqlite ];
> +
> +  phases = [ "unpackPhase" "buildPhase" "fixupPhase" ];

`phases` is being deprecated, use `dont*` instead. see https://github.com/NixOS/nixpkgs/issues/28910
