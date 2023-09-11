From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Mon, 11 Sep 2023 04:35:28 +0000
Message-ID: <244062.rc1320984455@nixpkgs.nixlore.dev>
In-Reply-To: <244062@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320984455
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +# Assert that the passed clang and GCC frontends are i686
> +assert builtins.all
> +  (llvmPackages:
> +  lib.assertMsg (llvmPackages.clang.system == "i686-linux") "Bambu frontends have to be i686 but ${llvmPackages.clang.name} is ${llvmPackages.clang.system}")
> +  clangFrontends;
> +assert builtins.all
> +  (gcc:
> +  lib.assertMsg (gcc.system == "i686-linux") "Bambu frontends have to be i686 but ${gcc.name} is ${gcc.system}")

`.system` is only the system on which the derivation will be built on, not the host.

Use `.stdenv.hostPlatform.system` instead

also add some lines between the asserts
