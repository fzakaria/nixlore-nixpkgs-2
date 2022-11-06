From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Sun, 06 Nov 2022 10:18:35 +0000
Message-ID: <199294.rc1014803266@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1014726498@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1014726498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1014803266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
> @@ -0,0 +1,32 @@
> +{ appimageTools, fetchurl, lib }:
> +let
> +  pname = "protonup-qt-bin";
> +  name = "protonup-qt";

> I am hardcoding `name` to avoid this, would it be preferable to add a line to rename it in the `extraInstallCommands`?

I think we are renaming the binary in every other appimage package.

See https://github.com/NixOS/nixpkgs/blob/a362cc95bd578019ab03558d7e39fadee9abfbbb/pkgs/applications/blockchains/mycrypto/default.nix#L35 (That package is still constructing name manually from pname+version which is no longer necessary.)

The problem with having a name variable here is that name is already occupied and set to ``${pname}-${version}`` hence should not be overwritten.

We should think about changing this but not in this PR.
