From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jazz2: switch to finalAttrs, use runCommandLocal for content, migrate to by-name
Date: Sat, 11 Nov 2023 20:29:14 +0000
Message-ID: <259774.rc1390281931@nixpkgs.nixlore.dev>
In-Reply-To: <259774.rc1390276352@nixpkgs.nixlore.dev>
References: <259774@nixpkgs.nixlore.dev> <259774.rc1390276352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259774#discussion_r1390281931
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "-DNCINE_OVERRIDE_CONTENT_PATH=${jazz2-content}"
> +  ] ++ lib.optionals (graphicsLibrary == "GLFW") [
> +    "-DGLFW_INCLUDE_DIR=${glfw}/include/GLFW"
> +  ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "${finalAttrs.finalPackage.meta.mainProgram} --version";

done, thanks
