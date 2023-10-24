From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv.mkDerivation: Reject MD5 in outputHash
Date: Tue, 24 Oct 2023 00:07:20 +0000
Message-ID: <255150.rc1369412112@nixpkgs.nixlore.dev>
In-Reply-To: <255150.patch.1cabb1c445f8@nixpkgs.nixlore.dev>
References: <255150@nixpkgs.nixlore.dev> <255150.patch.1cabb1c445f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255150#discussion_r1369412112
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -142,6 +142,13 @@ in
> [...]
>  
> +  # Check that mkDerivation rejects MD5 hashes
> +  rejectedHashes = lib.recurseIntoAttrs {
> +    md5 = testers.testBuildFailure (runCommand "md5 outputHash rejected" {
> +      outputHash = "md5-fPt7dxVVP7ffY3MxkQdwVw==";
> +    } "true");
> +  };
> +

This doesn't really work as you expect. `testBuildFailure` can only "catch" build failures, but the expression here already fails to evaluate. I think the previous test with `tryEval` should be done instead.
