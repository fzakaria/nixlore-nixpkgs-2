From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add integration tests for terminal emulators
Date: Tue, 21 Sep 2021 21:53:05 +0000
Message-ID: <103733.rc713446067@nixpkgs.nixlore.dev>
In-Reply-To: <103733.patch.694862304bf1@nixpkgs.nixlore.dev>
References: <103733@nixpkgs.nixlore.dev> <103733.patch.694862304bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103733#discussion_r713446067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/xterm/default.nix b/pkgs/applications/terminal-emulators/xterm/default.nix
> @@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    passthru = {
> -    tests = { inherit (nixosTests) xterm; };
> +    tests = { customTest = nixosTests.xterm; standardTest = nixosTests.terminal-emulators.xterm; };

```suggestion
    tests = {
      customTest = nixosTests.xterm;
      standardTest = nixosTests.terminal-emulators.xterm;
    };
```
