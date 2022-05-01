From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools ca-certificates.crt helper
Date: Sun, 01 May 2022 20:01:41 +0000
Message-ID: <170906.rc862515678@nixpkgs.nixlore.dev>
In-Reply-To: <170906.rc862340062@nixpkgs.nixlore.dev>
References: <170906@nixpkgs.nixlore.dev> <170906.rc862340062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170906#discussion_r862515678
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

The whole premise of this is that non-store paths are created at the container root from the paths below store paths, but you're right. What I was suggesting would run the risk of duplicating store paths. There's too many ways to add stuff and we should probably use the module system to take care of this stuff anyway. (poc: https://github.com/NixOS/nixpkgs/pull/148456). Your derivation will be helpful in the meanwhile.
