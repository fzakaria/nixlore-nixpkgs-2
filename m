From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools ca-certificates.crt helper
Date: Mon, 02 May 2022 06:11:37 +0000
Message-ID: <170906.rc862608330@nixpkgs.nixlore.dev>
In-Reply-To: <170906.rc862340062@nixpkgs.nixlore.dev>
References: <170906@nixpkgs.nixlore.dev> <170906.rc862340062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170906#discussion_r862608330
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -773,6 +773,11 @@ rec {
>      ln -s ${bashInteractive}/bin/bash $out/bin/sh
>    '';
>  
> +  # This provides /etc/ssl/certs/ca-certificates.crt
> +  caCertificates = runCommand "ca-certificates" { } ''
> +    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/etc/ssl/certs/ca-certificates.crt

Shouldn't this provide both names, like NixOS does? `ca-bundle.crt` and `ca-certificates.crt`.
