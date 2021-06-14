From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: refactor writeTextFile to be overridable, fixes #126344
Date: Mon, 14 Jun 2021 15:44:52 +0000
Message-ID: <126758.rc651066377@nixpkgs.nixlore.dev>
In-Reply-To: <126758.r683070056@nixpkgs.nixlore.dev>
References: <126758@nixpkgs.nixlore.dev> <126758.r683070056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126758#discussion_r651066377
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
> @@ -8,9 +8,46 @@
> [...]
> +      shopt -u extglob
> +      export -n BASHOPTS
> +    '';
> +    assert_fail = old: ''
> +      ! { ${old.checkPhase}; }
> +    '';
> +    plain = case: writeShellScript "test-trivial-plain-${case}" bash_script;
> +    callp = case: callPackage ({writeShellScript}: writeShellScript "test-trivial-callp-${case}" bash_script) {};

I don't think this one isn't necessary anymore since `callPackage` does *only* screw with `override` and if something else happened to `overrideAttrs`, the tests would fail anyways.
