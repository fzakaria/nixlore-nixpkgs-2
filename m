From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Mon, 11 Sep 2023 04:37:58 +0000
Message-ID: <244062.rc1320985471@nixpkgs.nixlore.dev>
In-Reply-To: <244062@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320985471
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +let
> +  # The clang 9 frontend is currently broken in bambu
> +  supportedLlvmMajorVersions = [ "7" "8" "10" "11" "12" "13" "16" ];
> +  supportedGccMajorVersions = [ "6" "7" "8" ];
> +
> +  wrapGcc = gcc: runCommand (gcc.name + "-with-libs")
> +    {
> +      buildInputs = [ makeWrapper ];

build time tools must be in `nativeBuildInputs` and `makeWrapper` should always be in `nativeBuildInputs`
