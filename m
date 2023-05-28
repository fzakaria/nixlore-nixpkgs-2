From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Sun, 28 May 2023 07:25:22 +0000
Message-ID: <234462.rc1208399942@nixpkgs.nixlore.dev>
In-Reply-To: <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev> <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#discussion_r1208399942
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/antidote/default.nix b/pkgs/shells/zsh/antidote/default.nix
> @@ -0,0 +1,29 @@
> +
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

```suggestion
{ lib, stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
```
Since this derivation doesn't involve any building and solely entails file copying, it would be more appropriate to utilize `stdenvNoCC` instead.
