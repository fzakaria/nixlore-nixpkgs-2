From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: init at 0.0.1
Date: Tue, 04 Jan 2022 18:11:22 +0000
Message-ID: <153496.rc778289100@nixpkgs.nixlore.dev>
In-Reply-To: <153496.patch.3951393fe99d@nixpkgs.nixlore.dev>
References: <153496@nixpkgs.nixlore.dev> <153496.patch.3951393fe99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153496#discussion_r778289100
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/obb.nix b/pkgs/development/interpreters/clojure/obb.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installPhase = ''
> +  runHook preInstall
> +
> +  install -Dm755 obb "$out/bin/obb"
> +  '';
> +
> +  installCheckPhase = ''
> +    $out/bin/obb --version | grep '${version}'

There is [`testVersion`](https://github.com/NixOS/nixpkgs/blob/de49d559382ea05a304589b6fc13c9be68351810/pkgs/build-support/trivial-builders.nix#L724-L755) which can be used here instead. See https://github.com/NixOS/nixpkgs/commit/255c2849248e331d7f0e56a041b80e0014a19177 for an example.


The simple 1 + 2 should also be a [package test](https://nixos.org/manual/nixpkgs/stable/#ssec-inline-package-tests-writing)
