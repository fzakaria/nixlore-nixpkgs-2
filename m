From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.4.0 -> 0.4.1
Date: Sun, 17 Sep 2023 19:04:59 +0000
Message-ID: <255589.rc1328131820@nixpkgs.nixlore.dev>
In-Reply-To: <255589.rc1328050842@nixpkgs.nixlore.dev>
References: <255589@nixpkgs.nixlore.dev> <255589.rc1328050842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255589#discussion_r1328131820
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/dioxus-cli/default.nix b/pkgs/development/tools/rust/dioxus-cli/default.nix
> @@ -32,10 +34,11 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  installCheckPhase = ''
> -    $out/bin/dx --version | grep "dioxus ${version}"
> -  '';
> +  passthru.tests.version = testers.testVersion {
> +    package = dioxus-cli;
> +    command = "${meta.mainProgram} --version";
> +    inherit version;
> +  };

Seems to work fine.
Tested by changing 'version' to '0.5.1'.

```
$ nix build .#dioxus-cli.passthru.tests.version
error: builder for '/nix/store/lp1c11ggf98yiwai7v9pxpb9gwn326g8-dioxus-cli-0.4.1-test-version.drv' failed with exit code 1;
       last 3 log lines:
       > Version string '0.5.1' not found!
       > The output was:
       > dioxus 0.4.1
       For full logs, run 'nix log /nix/store/lp1c11ggf98yiwai7v9pxpb9gwn326g8-dioxus-cli-0.4.1-test-version.drv'.
```
