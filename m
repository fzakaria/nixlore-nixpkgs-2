From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmpreaper: init at 1.6.17
Date: Mon, 27 Mar 2023 22:35:54 +0000
Message-ID: <223440.rc1149852178@nixpkgs.nixlore.dev>
In-Reply-To: <223440.patch.0980b86854dd@nixpkgs.nixlore.dev>
References: <223440@nixpkgs.nixlore.dev> <223440.patch.0980b86854dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223440#discussion_r1149852178
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, autoconf, automake }:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (final: {
```
and likewise a closing `)` at the end of the derivation. using `rec` is an older style and harder to extend.
