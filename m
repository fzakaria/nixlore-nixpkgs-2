From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Wed, 25 Jan 2023 13:42:58 +0000
Message-ID: <192197.rc1086656423@nixpkgs.nixlore.dev>
In-Reply-To: <192197.patch.42815b4a0ca4@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev> <192197.patch.42815b4a0ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#discussion_r1086656423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -1,5 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, python3, openssl, rustPlatform
> -, enableSystemd ? stdenv.isLinux, nixosTests
> +, enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd

FYI #212391 this broke the option
