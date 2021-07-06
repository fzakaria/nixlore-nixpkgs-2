From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kvmfr: init at $looking-glass-client.version
Date: Tue, 06 Jul 2021 16:37:55 +0000
Message-ID: <129460.rc664714790@nixpkgs.nixlore.dev>
In-Reply-To: <129460.patch.77488646553e@nixpkgs.nixlore.dev>
References: <129460@nixpkgs.nixlore.dev> <129460.patch.77488646553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129460#discussion_r664714790
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, kmod, looking-glass-client }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kvmfr-${version}-${kernel.version}";

`mkDerivation` already derives `name` as `${pname}-${version}`, so it is not required here. I'd also suspect that `${kernel.version}` is not required here, as it is already bound to the kernel version by having it as an input.
