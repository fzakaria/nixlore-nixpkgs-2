From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] testEqualDerivation: init
Date: Tue, 16 Nov 2021 12:50:17 +0000
Message-ID: <126718.rc750240187@nixpkgs.nixlore.dev>
In-Reply-To: <126718.patch.0edf0fd22074@nixpkgs.nixlore.dev>
References: <126718@nixpkgs.nixlore.dev> <126718.patch.0edf0fd22074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126718#discussion_r750240187
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -16,8 +18,16 @@ stdenv.mkDerivation rec {
> [...]
> +    version =
> +      testVersion { package = hello; };
> +
> +    invariant-under-noXlibs =
> +      testEqualDerivation
> +        "hello must not be rebuilt when environment.noXlibs is set."
> +        hello
> +        (nixos { environment.noXlibs = true; })._module.args.pkgs.hello;

Are we 'allowed' to refer to `_module`?
