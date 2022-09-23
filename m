From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Fri, 23 Sep 2022 21:12:15 +0000
Message-ID: <192639.rc979067655@nixpkgs.nixlore.dev>
In-Reply-To: <192639.rc979052468@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.rc979052468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r979067655
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
> @@ -45,14 +49,56 @@ buildBazelPackage rec {
> [...]
> +    patchShebangs\
> +      kythe-browse.sh \
> +      verilog/tools/diff/diff_obfuscate_mismatch_test.sh \
> +      verilog/tools/diff/diff_format_match_test.sh \
> +      verilog/tools/diff/diff_format_mismatch_test.sh \
> +      verilog/tools/diff/diff_format_lex_error_test.sh \
> +      verilog/tools/diff/diff_user_errors_test.sh \
> +      verilog/tools/diff/diff_obfuscate_match_test.sh \

It would probably also make sense to sort all these files alphabetically, so that it is easier to see which directories can be collapsed. `verilog/tools/formatter/` also looks like a good candidate to directory-apply.
