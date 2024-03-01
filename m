From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splatmoji: init at 1.2.0
Date: Fri, 01 Mar 2024 18:02:29 +0000
Message-ID: <211874.rc1509358276@nixpkgs.nixlore.dev>
In-Reply-To: <211874.patch.25b11158150e@nixpkgs.nixlore.dev>
References: <211874@nixpkgs.nixlore.dev> <211874.patch.25b11158150e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211874#discussion_r1509358276
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/splatmoji/default.nix b/pkgs/applications/misc/splatmoji/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  postPatch = ''
> +    patchShebangs ./build.sh
> +    patchShebangs ./test/unit_tests
> +  '';
> +
> +  buildPhase = ''
> +    ./build.sh ${version} dir
> +  '';

add `runHook preBuild` and `runHook postBuild`. here and for the other phases too.
