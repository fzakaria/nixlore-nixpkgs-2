From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/starship: init
Date: Sat, 08 Jan 2022 10:05:21 +0000
Message-ID: <149423.rc780653536@nixpkgs.nixlore.dev>
In-Reply-To: <149423.rc780420203@nixpkgs.nixlore.dev>
References: <149423@nixpkgs.nixlore.dev> <149423.rc780420203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149423#discussion_r780653536
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/starship.nix b/nixos/tests/starship.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    environment.systemPackages = map
> +      (shell: pkgs.writeScriptBin "expect-${shell}" ''
> +        #!${pkgs.expect}/bin/expect -f
> +
> +        spawn env TERM=xterm ${shell} -i
> +
> +        expect "<starship>" {

The `expect` script could run in `installCheckPhase`; however that would only test that the package is working, not that the NixOS module has installed it correctly.
