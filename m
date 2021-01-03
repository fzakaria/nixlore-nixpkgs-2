From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 09:38:37 +0000
Message-ID: <108275.rc550981526@nixpkgs.nixlore.dev>
In-Reply-To: <108275.patch.cea2b9eff478@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev> <108275.patch.cea2b9eff478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#discussion_r550981526
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -187,25 +203,16 @@ in pythonPackages.buildPythonApplication rec {
> [...]
> -      sha256 = "13n2gzmcgfi0m2ycl2r1hpczgksplnkc3y6b66vg57rx5y8nnv5c";
> -    })
> -
> -    # Fixes 548 tests due to breaking changes to the ast module
> -    # https://github.com/beetbox/beets/pull/3621
> -    # Can be dropped after 1.4.9
> -    ./compatibility-with-breaking-changes-to-the-ast-module.patch
> +    ./replaygain-default-ffmpeg.patch

```suggestion
    # Since we don't package bs1770gain, we make the replaygain plugin use ffmpeg by default
    ./replaygain-default-ffmpeg.patch
```
