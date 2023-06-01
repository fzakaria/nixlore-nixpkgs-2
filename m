From: "8-bit-fox" <8-bit-fox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Thu, 01 Jun 2023 11:44:55 +0000
Message-ID: <234428.rc1213027023@nixpkgs.nixlore.dev>
In-Reply-To: <234428.rc1212913650@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.rc1212913650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1213027023
X-GitHub-Login: 8-bit-fox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/please-cli/default.nix b/pkgs/applications/misc/please-cli/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    ln -s $out/bin/please.sh $out/bin/please
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = testers.testVersion {
> +    package = please-cli;
> +    command = "please --version";
> +    version = "v${finalAttrs.version}";

As `please --version` prints out the version with prefix `v`. So the `version = `-expression it seems to be necessary. At least that is how I read the last example in https://ryantm.github.io/nixpkgs/builders/testers/#tester-testVersion
