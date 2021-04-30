From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sof-firmware: 1.6 -> 1.7
Date: Fri, 30 Apr 2021 10:28:10 +0000
Message-ID: <121181.rc623776723@nixpkgs.nixlore.dev>
In-Reply-To: <121181.rc623638936@nixpkgs.nixlore.dev>
References: <121181@nixpkgs.nixlore.dev> <121181.rc623638936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121181#discussion_r623776723
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/sof-firmware/default.nix b/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
> @@ -3,29 +3,28 @@
> [...]
>      repo = "sof-bin";
> -    rev = "cbdec6963b2c2d58b0080955d3c11b96ff4c92f0";
> -    sha256 = "0la2pw1zpv50cywiqcfb00cxqvjc73drxwjchyzi54l508817nxh";
> +    rev = "v${version}";
> +    sha256 = "sha256-Z0Z4HLsIIuW8E1kFNhAECmzj1HkJVfbEw13B8V7PZLk=";
>    };
>  
>    phases = [ "unpackPhase" "installPhase" ];

Would this be acceptable? The binaries in this package must not be stripped or patchelfed.
```suggestion
  dontFixup = true;
```
