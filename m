From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2021-07-09
Date: Tue, 07 Jun 2022 10:57:53 +0000
Message-ID: <176565.rc891074523@nixpkgs.nixlore.dev>
In-Reply-To: <176565.rc890641117@nixpkgs.nixlore.dev>
References: <176565@nixpkgs.nixlore.dev> <176565.rc890641117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176565#discussion_r891074523
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      sha256 = "1hl2qn7402ia03kjkblj4q4wfypxkil99sivsyk2vrnwwpdp4nzx";
> +    };
> +    #sourceRoot = "${pname}-${version}/Quake";
> +
> +    makefile = "Makefile";
> +
> +    installPhase = ''
> +      runHook preInstall

Please keep the hooks. People sometimes needs to use `overrideAttrs` in packages, and ignoring the `preInstall`/`postInstall` hooks will cause the package to fail.

Also, if you eventually need to use some build hook, most of times they work by appending to the `pre`/`post` phases, and they will fail without error if you don't add it here.
