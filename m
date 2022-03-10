From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swtpm: fix build on darwin
Date: Thu, 10 Mar 2022 17:12:26 +0000
Message-ID: <163569.rc823959011@nixpkgs.nixlore.dev>
In-Reply-To: <163569.rc823944143@nixpkgs.nixlore.dev>
References: <163569@nixpkgs.nixlore.dev> <163569.rc823944143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163569#discussion_r823959011
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
> @@ -61,7 +66,7 @@ stdenv.mkDerivation rec {
>          '# define CERTTOOL_NAME "${gnutls}/bin/certtool"'
>    '';
>  
> -  doCheck = true;
> +  doCheck = stdenv.isLinux;

For whatever it's worth, I'm able to use this build of swtpm to successfully still boot/run a Windows 11 image via QEMU, so that use case does work.
