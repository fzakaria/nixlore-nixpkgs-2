From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools ca-certificates.crt helper
Date: Tue, 03 May 2022 08:29:37 +0000
Message-ID: <170906.rc863569466@nixpkgs.nixlore.dev>
In-Reply-To: <170906.rc862340062@nixpkgs.nixlore.dev>
References: <170906@nixpkgs.nixlore.dev> <170906.rc862340062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170906#discussion_r863569466
X-GitHub-Login: Sohalt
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

`ca-bundle.crt` is the name of the bundle in `$out` of cacert, so it's already set up by the dockerTools symlink. We might want to add the other symlink from the ca module for Fedora compatibility though.
