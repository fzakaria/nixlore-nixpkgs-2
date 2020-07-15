From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 3.2.1 -> 3.6.1
Date: Wed, 15 Jul 2020 11:55:33 +0000
Message-ID: <93165.rc454995291@nixpkgs.nixlore.dev>
In-Reply-To: <93165.rc454889932@nixpkgs.nixlore.dev>
References: <93165@nixpkgs.nixlore.dev> <93165.rc454889932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93165#discussion_r454995291
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -46,24 +49,23 @@ buildGoPackage rec {
> [...]
>      make -C builddir install LOCALSTATEDIR=$out/var
>      chmod 755 $out/libexec/singularity/bin/starter-suid
> -    wrapProgram $out/bin/singularity --prefix PATH : ${stdenv.lib.makeBinPath propagatedBuildInputs}
> +    runHook postInstall
>    '';
>  
>    postFixup = ''
>      find $out/libexec/ -type f -executable -exec remove-references-to -t ${go} '{}' + || true

I think it would be valuable to do so, libexec is part of the FHS so we should expect some binaries to land there.
