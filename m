From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: enable some basic tests
Date: Mon, 22 Nov 2021 02:25:43 +0000
Message-ID: <144946.rc753907811@nixpkgs.nixlore.dev>
In-Reply-To: <144946.patch.5adc3817a0d6@nixpkgs.nixlore.dev>
References: <144946@nixpkgs.nixlore.dev> <144946.patch.5adc3817a0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144946#discussion_r753907811
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -217,6 +216,32 @@ stdenv.mkDerivation rec {
> [...]
> +  checkInputs = [ socat ];
> +  preCheck = ''
> +    # time limits are a little meagre for a build machine that's
> +    # potentially under load.
> +    substituteInPlace ../tests/unit/meson.build \
> +      --replace 'timeout: slow_tests' 'timeout: 50 * slow_tests'
> +    substituteInPlace ../tests/qtest/meson.build \
> +      --replace 'timeout: slow_qtests' 'timeout: 50 * slow_qtests'

Might be worth seeing if upstream will increase their timeouts — I imagine fewer spurious failures due to timeouts would make development easier.
