From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmh: fix static build
Date: Fri, 01 Jan 2021 16:08:10 +0000
Message-ID: <105923.rc550781653@nixpkgs.nixlore.dev>
In-Reply-To: <105923.patch.600212b787be@nixpkgs.nixlore.dev>
References: <105923@nixpkgs.nixlore.dev> <105923.patch.600212b787be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105923#discussion_r550781653
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -10,6 +10,11 @@ in stdenv.mkDerivation rec {
>      sha256 = "1q97p4g3f1q2m567i2dbx7mm7ixw3g91ww2rymwj42cxk9iyizhv";
>    };
>  
> +  postPatch = stdenv.lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) ''

But you didn’t drop the optional (which should have been optionalString btw)
