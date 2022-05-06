From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bats: improve package; move installCheck to passthru
Date: Fri, 06 May 2022 03:44:43 +0000
Message-ID: <170019.rc866469129@nixpkgs.nixlore.dev>
In-Reply-To: <170019.rc865619093@nixpkgs.nixlore.dev>
References: <170019@nixpkgs.nixlore.dev> <170019.rc865619093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170019#discussion_r866469129
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/default.nix b/pkgs/development/interpreters/bats/default.nix
> @@ -31,32 +37,99 @@ resholve.mkDerivation rec {
> [...]
> +    name = "${bats.name}-tests";
> +    installCheckInputs = [
> +      ncurses
> +      parallel # skips some tests if it can't detect
> +      flock # skips some tests if it can't detect
> +      ps
> +    ] ++ lib.optionals stdenv.isDarwin [ lsof ];
> +    inherit doInstallCheck;

Ah. That makes sense, now--though it doesn't work in this case. 

I may have mis-designed resholve's Nix API, but it [produces an inner derivation](https://github.com/NixOS/nixpkgs/blob/d59dd43e49f24b58fe8d5ded38cbdf00c3da4dc2/pkgs/development/misc/resholve/resholve-utils.nix#L152-L171) straightforwardly, and then [uses it as the source for an outer derivation that is passed through resholve](https://github.com/NixOS/nixpkgs/blob/d59dd43e49f24b58fe8d5ded38cbdf00c3da4dc2/pkgs/development/misc/resholve/resholve-utils.nix#L173-L202).

I'm not sure if that is at all persuasive, but resholve's Nix API and this test can be incrementally improved in subsequent PRs.

Edit: 
It may help if I am more concrete... 

The test here overrides the inner (unresholved) output as a kludge to get access to the normal build's tests directory, but then it's using the outer (resholved) output to actually run the those tests.
