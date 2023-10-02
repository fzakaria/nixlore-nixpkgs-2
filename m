From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Mon, 02 Oct 2023 23:01:20 +0000
Message-ID: <256417.rc1343241006@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1339396686@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1339396686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1343241006
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -474,6 +523,138 @@ done
> [...]
> +mkdir -p "b/$(seq -s/ 100)"
> +# But that can be avoided by short-circuiting if the file a (here intentionally ordered before b) is checked first.
> +# In a more realistic scenario, some directories might need to be recursed into,
> +# but a file would be quickly found to trigger the short-circuit.
> +touch a
> +(
> +    # Locally limit the stack to 100 * 1024 bytes, this would cause a stack overflow if the short-circuiting isn't implemented
> +    ulimit -s 100

@infinisil it doesn't fail with or without `ulimit` when using `nix-build`, but does the same as previously when running test script directly. Note though that the output store path when using `nix-build` is `/nix/store/7gf7wnp28h77gl5y1k2pw3n2pmxg6b57-nixpkgs-lib-tests-nix-2.17.0`.
