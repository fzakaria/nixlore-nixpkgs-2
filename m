From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewrite-tbd: avoid infinite recursion when cmake is not cmakeMinimal
Date: Tue, 30 May 2023 05:41:19 +0000
Message-ID: <234855.rc1209729498@nixpkgs.nixlore.dev>
In-Reply-To: <234855.patch.259b15f25d4d@nixpkgs.nixlore.dev>
References: <234855@nixpkgs.nixlore.dev> <234855.patch.259b15f25d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234855#discussion_r1209729498
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/rewrite-tbd/default.nix b/pkgs/os-specific/darwin/rewrite-tbd/default.nix
> @@ -11,9 +11,18 @@ stdenv.mkDerivation {
> [...]
> +  # Nix takes care of these paths. Avoiding the use of `pkg-config` prevents an infinite recursion.
> +  postPatch = ''
> +    substituteInPlace Makefile.boot \
> +      --replace '$(shell pkg-config --cflags yaml-0.1)' "" \
> +      --replace '$(shell pkg-config --libs yaml-0.1)' "-lyaml"
> +  '';
> +
> +  nativeBuildInputs = [ gnumake ];

```suggestion
```
