From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] antlr4_11: init
Date: Wed, 19 Oct 2022 20:50:44 +0000
Message-ID: <191299.rc999922066@nixpkgs.nixlore.dev>
In-Reply-To: <191299.patch.83b0d09f1c09@nixpkgs.nixlore.dev>
References: <191299@nixpkgs.nixlore.dev> <191299.patch.83b0d09f1c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191299#discussion_r999922066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
> @@ -0,0 +1,157 @@
> [...]
> +        inherit version;
> +        src = self.source;
> +
> +        outputs = [ "out" "dev" "doc" ];
> +
> +        nativeBuildInputs = [ cmake ninja pkg-config ];
> +        buildInputs =
> +          lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.CoreFoundation;

```suggestion
        buildInputs = lib.optional stdenv.isDarwin CoreFoundation;
```
normally we inherit this in top-level.
