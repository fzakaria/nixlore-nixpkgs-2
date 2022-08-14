From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Sun, 14 Aug 2022 06:16:00 +0000
Message-ID: <175649.rc945235090@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc909507440@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc909507440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r945235090
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -259,13 +266,16 @@ else let
> [...]
>      (removeAttrs attrs
> -      ["meta" "passthru" "pos"
> +      (["meta" "passthru" "pos"
>         "checkInputs" "installCheckInputs"
>         "__darwinAllowLocalNetworking"
>         "__impureHostDeps" "__propagatedImpureHostDeps"
> -       "sandboxProfile" "propagatedSandboxProfile"])
> +       "sandboxProfile" "propagatedSandboxProfile"]

I'm resolving this conversation because of scope creep.

Structured attrs is primarily a builder-level change. My suggestion here to change `mkDerivation` is both too ambitious for bundling in with this PR and not ambitious enough by itself. It is better to do it later, perhaps bundled with more improvements.
