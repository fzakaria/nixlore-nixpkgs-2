From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Sun, 06 Nov 2022 00:02:43 +0000
Message-ID: <199294.rc1014744662@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1014726498@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1014726498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1014744662
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
> @@ -0,0 +1,32 @@
> +{ appimageTools, fetchurl, lib }:
> +let
> +  pname = "protonup-qt-bin";
> +  name = "protonup-qt";

When using the appimage wrapper, the resulting binary name is set to `name`. This change will make the output binary `$out/bin/protonup-qt-2.7.4`, which will then change every time the package is updated. I am hardcoding `name` to avoid this, would it be preferable to add a line to rename it in the `extraInstallCommands`?
