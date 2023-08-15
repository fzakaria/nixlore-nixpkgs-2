From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 09:00:12 +0000
Message-ID: <249297.rc1294351622@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.e8036dd191c1@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.e8036dd191c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294351622
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  disabled = pythonOlder "3.9" || pythonAtLeast "3.11";
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    openssl_1_1

This was suggested as a dirty fix here: https://github.com/NixOS/nixpkgs/pull/243583#discussion_r1267562718.

A potentially better solution was suggested here: https://github.com/NixOS/nixpkgs/pull/243583#issuecomment-1641450848. I tried that approach for some time, but I found [the linked build instructions](https://www.paddlepaddle.org.cn/documentation/docs/en/install/compile/linux-compile_en.html#compile-on-linux-from-source-code) to be too difficult to follow.
