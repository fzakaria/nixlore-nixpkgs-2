From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trace-cmd: 2.9-dev -> 2.9.1+2, kernelshark: 1.1 -> 1.2
Date: Sun, 21 Mar 2021 22:04:23 +0000
Message-ID: <115925.rc598344934@nixpkgs.nixlore.dev>
In-Reply-To: <115925.rc598332191@nixpkgs.nixlore.dev>
References: <115925@nixpkgs.nixlore.dev> <115925.rc598332191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115925#discussion_r598344934
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/default.nix b/pkgs/os-specific/linux/trace-cmd/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchgit, asciidoc, docbook_xsl, libxslt }:
>  stdenv.mkDerivation {
>    pname = "trace-cmd";
> -  version = "2.9-dev";
> +  version = "2.9.1+2";           # 2.9.1 + two "fix" commits

I can live with 2.9.1, but it's not precise. The problem is that both trace-cmd and kernelshark live in the same repository (at least for the last released versions) and their versions are not synchronized. kernelshark-1.2 is tagged few commits after trace-cmd 2.9.1.

If you think that such imprecision is not important in nixpkgs, I'll happily apply your suggestion.
