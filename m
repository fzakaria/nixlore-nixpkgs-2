From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: wrap all time-dependent commands with faketime
Date: Mon, 24 Apr 2023 13:06:05 +0000
Message-ID: <227873.rc1175256939@nixpkgs.nixlore.dev>
In-Reply-To: <227873.patch.01379d9b2f89@nixpkgs.nixlore.dev>
References: <227873@nixpkgs.nixlore.dev> <227873.patch.01379d9b2f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227873#discussion_r1175256939
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -235,19 +235,12 @@ in (buildEnv {
> [...]
>      texlinks "$out/bin" && wrapBin
> -    FORCE_SOURCE_DATE=1 fmtutil --sys --all | grep '^fmtutil' # too verbose
> -    #texlinks "$out/bin" && wrapBin # do we need to regenerate format links?
>  
> -    # tex intentionally ignores SOURCE_DATE_EPOCH even when FORCE_SOURCE_DATE=1
> +    # many formats still ignore SOURCE_DATE_EPOCH even when FORCE_SOURCE_DATE=1
> +    # we shall rely on libfaketime until all issues are fixed upstream (and it is still not enough for full reproducibility yet)
>      # https://salsa.debian.org/live-team/live-build/-/blob/master/examples/hooks/reproducible/0139-reproducible-texlive-binaries-fmt-files.hook.chroot#L52

this file moved, maybe update the reference to https://salsa.debian.org/live-team/live-build/-/blob/master/examples/hooks/reproducible/2006-reproducible-texlive-binaries-fmt-files.hook.chroot#L52 ?
