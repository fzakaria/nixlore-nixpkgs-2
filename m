From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Mon, 27 Dec 2021 22:46:29 +0000
Message-ID: <152021.rc775664675@nixpkgs.nixlore.dev>
In-Reply-To: <152021.rc775664575@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev> <152021.rc775664575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#discussion_r775664675
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gradle unzip makeWrapper icoutils
> +  ] ++ lib.optional stdenv.isDarwin xcbuild;
> +
> +  dontStrip = true;
> +
> +  buildPhase = ''

Don't ask me why the linux build is ok without any of this trickery :point_up: 

(perhaps it would be neater putting this in a `preBuild` hook or something)
