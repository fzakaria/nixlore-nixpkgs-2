From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Tue, 20 Jun 2023 02:44:37 +0000
Message-ID: <182807.rc1234673977@nixpkgs.nixlore.dev>
In-Reply-To: <182807.rc1234650738@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.rc1234650738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r1234673977
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -464,6 +472,8 @@ rec {
>              if lib.versionAtLeast (parsed.cpu.version or "0") "6"
>              then abis.gnueabihf
>              else abis.gnueabi
> +          # Default ppc64 BE to ELFv2
> +          else if isPower64 parsed && isBigEndian parsed then abis.gnuabielfv2

428c5456060ebe25ac889d9f666dfd3d114cbff0
