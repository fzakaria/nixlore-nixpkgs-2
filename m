From: "dummy987654321" <dummy987654321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] split uboot initrds into own builds
Date: Mon, 24 Jul 2023 15:31:05 +0000
Message-ID: <182853.rc1272427758@nixpkgs.nixlore.dev>
In-Reply-To: <182853.patch.32ea13d58ef4@nixpkgs.nixlore.dev>
References: <182853@nixpkgs.nixlore.dev> <182853.patch.32ea13d58ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182853#discussion_r1272427758
X-GitHub-Login: dummy987654321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
> @@ -44,35 +44,17 @@ in
> [...]
>  }: runCommand name {
>    compress = "${_compressorExecutable} ${lib.escapeShellArgs _compressorArgsReal}";
>    passthru = {
>      compressorExecutableFunction = _compressorFunction;
>      compressorArgs = _compressorArgsReal;
>    };
>  
> -  inherit extension makeUInitrd uInitrdArch prepend;

I believe `inherit extension prepend;` is missing
