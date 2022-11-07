From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Mon, 07 Nov 2022 19:44:26 +0000
Message-ID: <196556.rc1015831457@nixpkgs.nixlore.dev>
In-Reply-To: <196556.rc1002223827@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.rc1002223827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1015831457
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
> @@ -0,0 +1,59 @@
> +{ lib, stdenv, fetchFromGitLab, autoconf, automake, pkg-config, libtool, kmod, iproute2, kernel ? null }:

That should not be there, it does build some binaries that is used as a front-end for the bus, but they seem to need the kernel headers when running configure.
