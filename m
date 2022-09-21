From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Wed, 21 Sep 2022 01:27:56 +0000
Message-ID: <189718.rc975953956@nixpkgs.nixlore.dev>
In-Reply-To: <189718.patch.c90b6a859bba@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.patch.c90b6a859bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r975953956
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -34,14 +35,12 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.enableFeature stdenv.isLinux "systemd")
> +    (lib.enableFeature polkitSupport "polkit")
> +  ] ++ lib.optionals stdenv.isLinux [
>      "--enable-ipcdir=/run/pcscd"
> -    "--enable-polkit"
>      "--with-systemdsystemunitdir=${placeholder "bin"}/lib/systemd/system"
> -  ] else [
> -    "--disable-libsystemd"

Isn't this deletion going to break Darwin builds?
