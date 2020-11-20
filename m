From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: patch CVE-2020-28928
Date: Fri, 20 Nov 2020 19:28:55 +0000
Message-ID: <104385.rc527925667@nixpkgs.nixlore.dev>
In-Reply-To: <104385.patch.138abad75727@nixpkgs.nixlore.dev>
References: <104385@nixpkgs.nixlore.dev> <104385.patch.138abad75727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104385#discussion_r527925667
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -62,6 +62,8 @@ stdenv.mkDerivation rec {
>        url = "https://raw.githubusercontent.com/openwrt/openwrt/87606e25afac6776d1bbc67ed284434ec5a832b4/toolchain/musl/patches/300-relative.patch";
>        sha256 = "0hfadrycb60sm6hb6by4ycgaqc9sgrhh42k39v8xpmcvdzxrsq2n";
>      })
> +    # wcsnrtombs destination buffer overflow, remove >= 1.2.2
> +    ./CVE-2020-28928.patch

Why not fetchpatch https://www.openwall.com/lists/oss-security/2020/11/20/4/1 directly?
