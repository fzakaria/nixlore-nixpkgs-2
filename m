From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.4.0 -> 0.4.1
Date: Sun, 17 Sep 2023 06:22:46 +0000
Message-ID: <255589.rc1328050842@nixpkgs.nixlore.dev>
In-Reply-To: <255589.patch.5fd7abad6408@nixpkgs.nixlore.dev>
References: <255589@nixpkgs.nixlore.dev> <255589.patch.5fd7abad6408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255589#discussion_r1328050842
X-GitHub-Login: ahirner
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

Not sure if this is correct, namely wether `passthru.tests.version` is run as intended and a full replacement of the install check.
