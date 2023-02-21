From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] express #208478 as assertions
Date: Tue, 21 Feb 2023 19:35:11 +0000
Message-ID: <210019.rc1113491129@nixpkgs.nixlore.dev>
In-Reply-To: <210019.rc1110927773@nixpkgs.nixlore.dev>
References: <210019@nixpkgs.nixlore.dev> <210019.rc1110927773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210019#discussion_r1113491129
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -258,10 +262,14 @@ in
> [...]
> -  (prevStage: stageFun prevStage {
> +  (prevStage:
> +    # previous stage0 stdenv:
> +    assert isFromBootstrapFiles prevStage.binutils.bintools;
> +    assert isFromBootstrapFiles prevStage."${localSystem.libc}";
> +    assert isFromBootstrapFiles prevStage.gcc-unwrapped;
> +    assert isFromBootstrapFiles prevStage.coreutils;
> +    assert isFromBootstrapFiles prevStage.gnugrep;

Ah, yeah. Negative assertions would not fit nicely either. Never mind me then.
