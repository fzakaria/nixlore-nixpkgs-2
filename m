From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Init at 4.14
Date: Tue, 21 Sep 2021 19:55:24 +0000
Message-ID: <128592.rc713372493@nixpkgs.nixlore.dev>
In-Reply-To: <128592.patch.f0b20bad9cb4@nixpkgs.nixlore.dev>
References: <128592@nixpkgs.nixlore.dev> <128592.patch.f0b20bad9cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128592#discussion_r713372493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    sha256 = "0viw2x4ckjwiylb92w85k06b0g9pmamjy2yqs7fxfqbmfadkf1yr";
> +  };
> +in stdenvNoCC.mkDerivation rec {
> +  name = "coreboot-toolchain";
> +  version = version_coreboot;
> +  src = tar_coreboot;
> +
> +  buildInputs = [ gnat11 perl curl gnumake git bison zlib flex ];

```suggestion
  nativeBuildInputs = [ perl gnumake git bison flex ];

  buildInputs = [ gnat11 curl zlib ];
```
