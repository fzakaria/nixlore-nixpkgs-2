From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 03 Jan 2023 15:15:17 +0000
Message-ID: <202347.rc1060681604@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1060681604
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -114,11 +116,9 @@ in rec {
> [...]
> -      ${lib.optionalString targetPlatform.isAarch64 ''
> -        # copy sigtool
> -        cp -d ${pkgs.darwin.sigtool}/bin/sigtool $out/bin
> -        cp -d ${pkgs.darwin.sigtool}/bin/codesign $out/bin
> -      ''}
> +      # copy sigtool
> +      cp -d ${pkgs.darwin.sigtool}/bin/sigtool $out/bin
> +      cp -d ${pkgs.darwin.sigtool}/bin/codesign $out/bin

I removed the conditions around codesigning to keep both archs more in sync. They don't harm intel, and only affect the bootstrap.
