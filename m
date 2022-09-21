From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Wed, 21 Sep 2022 08:24:45 +0000
Message-ID: <189718.rc976196206@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc975953956@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc975953956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r976196206
X-GitHub-Login: rnhmjoj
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

Notice the `lib.enableFeature stdenv.isLinux "systemd"` above: it should be equivalent but cleaner..
