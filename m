From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Thu, 18 May 2023 16:48:41 +0000
Message-ID: <230900.rc1198051576@nixpkgs.nixlore.dev>
In-Reply-To: <230900.rc1198015195@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev> <230900.rc1198015195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1198051576
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fermyon_spin/default.nix b/pkgs/development/tools/fermyon_spin/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    zlib
> +    gcc-unwrapped

The package requires `libgcc_s.so.1`, otherwise the `patchelf` fails.
It's in `glibc`, `gcc-unwrapped` and a few others.
Which one would be recommended to add?
