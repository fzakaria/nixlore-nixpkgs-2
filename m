From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Thu, 05 Jan 2023 15:22:49 +0000
Message-ID: <208793.rc1062594443@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1062157810@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1062157810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1062594443
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -138,11 +138,157 @@ pkgs.mkShell rec {
> [...]
> +    EOF
>    '';
> +
> +  passthru.tests = {
> +    sdkmanager-licenses-test = pkgs.runCommand "sdkmanager-licenses-test" {
> +      buildInputs = [ androidSdk jdk ];
> +    } ''
> +      if [[ ! $(sdkmanager --licenses) =~ "All SDK package licenses not accepted." ]]; then

fixed on [a39b895](https://github.com/NixOS/nixpkgs/pull/208793/commits/a39b895f77668a0b58b53702729b9d5d7101963d)
