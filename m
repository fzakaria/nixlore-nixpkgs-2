From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmh: fix static build
Date: Tue, 15 Dec 2020 17:04:56 +0000
Message-ID: <105923.rc543524216@nixpkgs.nixlore.dev>
In-Reply-To: <105923.patch.600212b787be@nixpkgs.nixlore.dev>
References: <105923@nixpkgs.nixlore.dev> <105923.patch.600212b787be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105923#discussion_r543524216
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -10,6 +10,10 @@ in stdenv.mkDerivation rec {
>      sha256 = "1q97p4g3f1q2m567i2dbx7mm7ixw3g91ww2rymwj42cxk9iyizhv";
>    };
>  
> +  postPatch = stdenv.lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    sed -i 's/ar /${stdenv.hostPlatform.config}-ar /' sbr/Makefile.in

```suggestion
    substituteInPlace sbr/Makefile.in --replace 'ar ' '$(AR) '
```
Using substituteInPlace will give warnings if substitution could not be performed – that helps with maintenance. Would be nice to submit a patch for this upstream.
