From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use optionalString
Date: Mon, 13 Feb 2023 20:53:58 +0000
Message-ID: <214996.rc1105005216@nixpkgs.nixlore.dev>
In-Reply-To: <214996.rc1103907092@nixpkgs.nixlore.dev>
References: <214996@nixpkgs.nixlore.dev> <214996.rc1103907092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214996#discussion_r1105005216
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -95,13 +96,15 @@ stdenv.mkDerivation rec {
> [...]
> -  '';
> +  checkPhase =
> +    let
> +      excludedTestsRegex = lib.optionalString (excludedTests != [ ]) "(${lib.concatStringsSep "|" excludedTests})";
> +    in
> +    ''
> +      runHook preCheck
> +      ctest -E "${excludedTestsRegex}" --output-on-failure

not related to this PR, therefore i will close this thread.

But I agree, that it seems odd.
