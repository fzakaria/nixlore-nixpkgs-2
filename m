From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Fri, 23 Sep 2022 20:45:26 +0000
Message-ID: <192639.rc979052468@nixpkgs.nixlore.dev>
In-Reply-To: <192639.patch.6b1a33bede0e@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.patch.6b1a33bede0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r979052468
X-GitHub-Login: SuperSandro2000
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

```suggestion
      verilog/tools/diff/ \
```
It is also acceptable to patch directories we should just avoid . and many files.
