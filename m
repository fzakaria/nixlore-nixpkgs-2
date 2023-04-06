From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.bin.core{,-big}: fix cross compilation
Date: Thu, 06 Apr 2023 04:07:04 +0000
Message-ID: <223303.rc1159261392@nixpkgs.nixlore.dev>
In-Reply-To: <223303.patch.089675b38b03@nixpkgs.nixlore.dev>
References: <223303@nixpkgs.nixlore.dev> <223303.patch.089675b38b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223303#discussion_r1159261392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -216,7 +236,18 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
>          else
>            extraConfig=""
>          fi
> -
> +  '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform)

```suggestion
  '' + lib.optionalString (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))
```
