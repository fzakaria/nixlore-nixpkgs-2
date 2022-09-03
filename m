From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 17:57:04 +0000
Message-ID: <189539.rc962186368@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962186368
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, patches ? [ ]
> +, npmDepsHash ? ""
> +, nativeBuildInputs ? [ ]
> +, buildInputs ? [ ]
> +, ...
> +} @ args:
> +
> +assert npmDepsHash != "";

Why do we assert this? An empty string will print the `warning: empty hash found, assuming all null` warning, that seems useful to have. Also less effort to type out that `lib.fakeSha256` which has the same effect.

I also think we should throw a more descriptive error with asserts, if we decide to keep this.
