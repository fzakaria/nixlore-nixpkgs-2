From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Tue, 04 May 2021 15:57:56 +0000
Message-ID: <119942.rc625905695@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc625864315@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc625864315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r625905695
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -19,6 +19,58 @@ in rec {
> [...]
> +              # arise from flipping an overlay's parameters in some cases.
> +              let x = f0 super;
> +              in
> +                if builtins.isFunction x
> +                then f0 self super # double call looks inefficient, but `f0 super` was a cheap thunk
> +                else x;
> +          in
> +            makeDerivationExtensible (self: let super = rattrs self; in super // f self super)) (rattrs r);

err I mean the previous arg has the extra paren at the end: these are arguments to `mkDerivation_` not `makeDerivationExtensible`.
