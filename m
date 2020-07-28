From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pwntools + unicorn update
Date: Tue, 28 Jul 2020 11:06:26 +0000
Message-ID: <93927.rc461498721@nixpkgs.nixlore.dev>
In-Reply-To: <93927.patch.8b633d8b3c6d@nixpkgs.nixlore.dev>
References: <93927@nixpkgs.nixlore.dev> <93927.patch.8b633d8b3c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93927#discussion_r461498721
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unicorn-emu/default.nix b/pkgs/development/libraries/unicorn-emu/default.nix
> @@ -1,17 +1,30 @@
> [...]
> +  doCheck = true;
> +
> +  checkInputs = [
> +    cmocka
> +    hexdump
> +    python.pkgs.setuptools
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    (writeScriptBin "gobjcopy" ''

in case this solves the issue, please replace it with `writeShellScriptBin` and remove the shebang.
