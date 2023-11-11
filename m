From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jazz2: switch to finalAttrs, use runCommandLocal for content, migrate to by-name
Date: Sat, 11 Nov 2023 19:40:49 +0000
Message-ID: <259774.rc1390276352@nixpkgs.nixlore.dev>
In-Reply-To: <259774.patch.80aced8d5cb1@nixpkgs.nixlore.dev>
References: <259774@nixpkgs.nixlore.dev> <259774.patch.80aced8d5cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259774#discussion_r1390276352
X-GitHub-Login: OPNA2608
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

Not necessary as that's the default. Only need to specify `command` if the program has a version flag other than `--version`, needs more setup to work in the test environment, or normally returns a non-zero status code when printing the version. Checked locally, and default works fine.

```suggestion
```
