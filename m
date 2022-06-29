From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Wed, 29 Jun 2022 11:23:47 +0000
Message-ID: <173484.rc909511718@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.5bec894dc12d@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.5bec894dc12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r909511718
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/mpris2.nix b/pkgs/applications/audio/deadbeef/plugins/mpris2.nix
> @@ -1,21 +1,29 @@
> -{ lib, stdenv, fetchurl, pkg-config, deadbeef, glib }:
> +{ lib, stdenv, fetchFromGitHub
> +, deadbeef
> +, autoreconfHook, pkg-config
> +, glib
> +}:

Since we are refactoring, maybe we should go with a more `git blame`-compatible scheme:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, deadbeef
, autoreconfHook
, pkg-config
, glib
}:
```
