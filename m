From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Wed, 21 Jul 2021 10:56:44 +0000
Message-ID: <130847.rc673871459@nixpkgs.nixlore.dev>
In-Reply-To: <130847.rc673524432@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev> <130847.rc673524432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#discussion_r673871459
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -27,13 +40,23 @@ buildPythonApplication rec {
> [...]
>      hid
>      hjson
>      jsonschema
>      milc
>      pygments
> +    pyrsistent
>      pyusb
> +  ] ++ [ # Binaries need to be in the path so this is in propagatedBuildInputs

There's already a wrapper in `buildPythonApplication` that adds things to the `PATH`, it doesn't make sense to me to wrap the same binary twice
