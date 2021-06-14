From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: refactor writeTextFile to be overridable, fixes #126344
Date: Mon, 14 Jun 2021 15:48:00 +0000
Message-ID: <126758.rc651068794@nixpkgs.nixlore.dev>
In-Reply-To: <126758.r683070056@nixpkgs.nixlore.dev>
References: <126758@nixpkgs.nixlore.dev> <126758.r683070056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126758#discussion_r651068794
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
> @@ -192,13 +229,25 @@ let
> [...]
> -  ${lib.concatMapStringsSep "\n" (test: writeTest "success" test.name test) (lib.attrValues simple)}
> -  ${lib.concatMapStringsSep "\n" (test: writeTest "success" test.name test) (lib.attrValues path)}
> +  ${enabledTest "bin" (lib.concatMapStringsSep "\n" (test: writeTest "success" test.name "${test}/bin/${test.name}") (lib.attrValues bin))}
> +  # NOTE: this is a bit of a hack. We don't want to actually run the outputs of these tests, because they are the
> +  # _result_ scripts of the writeShellScript, not the checker script. The "test" is run implicitly in that
> +  # the mkDerivation's buildCommand will abort if the checkPhase (from writeTextFile) fails.
> +  # So: the comment here forces the evaluation but doesn't actually call the scripts.
> +  #${enabledTest "trivial" (lib.concatStringsSep " " (lib.attrValues trivial))}

Why not run them? Just make something that outputs `success` and uses the crazy globbing stuff in a way that doesn't print anything to `stdout`.
