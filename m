From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Mon, 23 Oct 2023 17:17:49 +0000
Message-ID: <157161.rc1369009105@nixpkgs.nixlore.dev>
In-Reply-To: <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r1369009105
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/default.nix b/nixos/tests/nixos-test-driver/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  mkTest =
> +    name:
> +    { script
> +    , nodes ? { inherit (machines) basic; }
> +    , enableOCR ? false
> +    , skipTypeCheck ? false
> +    }:
> +    import ../make-test-python.nix

This could be simplified with [`pkgs.testers.runNixOSTest`](https://nixos.org/manual/nixpkgs/unstable/#tester-runNixOSTest). Also evals faster because it reuses `pkgs`.
