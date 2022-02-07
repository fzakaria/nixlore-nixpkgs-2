From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 00:20:45 +0000
Message-ID: <155108.rc800254894@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800254894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    echo "CommandLine/command_line.cir" > $EXLUDE_TESTS_FILE
> +
> +    $TEST_ROOT/TestScripts/run_xyce_regression \
> +      --output="$(pwd)/Xyce_Test" \
> +      --xyce_test="''${TEST_ROOT}" \
> +      --taglist="$($TEST_ROOT/TestScripts/suggestXyceTagList.sh "$XYCE_BINARY" | sed -E -e 's/TAGLIST=([^ ]+).*/\1/' -e '2,$d')" \
> +      --resultfile="$(pwd)/test_results" \
> +      ${if withMPI then "--excludelist=$EXLUDE_TESTS_FILE" else ""} \

```suggestion
      ${lib.optionalString withMPI "--excludelist=$EXLUDE_TESTS_FILE"} \
```
