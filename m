From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.perf: apply upstream patch for binutils-2.39
Date: Tue, 16 Aug 2022 22:15:56 +0000
Message-ID: <186318.rc947293455@nixpkgs.nixlore.dev>
In-Reply-To: <186318.patch.ca07cc0c5c1f@nixpkgs.nixlore.dev>
References: <186318@nixpkgs.nixlore.dev> <186318.patch.ca07cc0c5c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186318#discussion_r947293455
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
> @@ -15,6 +15,13 @@ stdenv.mkDerivation {
>  
>    inherit (kernel) src;

```suggestion

assert !(versionAtLeast kernel.version "5.19") -> throw "perf with binutils >= 2.39 requires kernel >= 5.19";
