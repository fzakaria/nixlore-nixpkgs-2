From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Thu, 13 Jul 2023 21:58:21 +0000
Message-ID: <240808.rc1263088930@nixpkgs.nixlore.dev>
In-Reply-To: <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1263088930
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    nativeBuildInputs = [ pijul ];
> +
> +    dontUnpack = true;
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      pijul clone \

(re: message in matrix) I think this is fine in installPhase, at least the "putting stuff in $out" part fits here, and splitting it up to only move files to $out here seems like unnecessarily making it more complicated
