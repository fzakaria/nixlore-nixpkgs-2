From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Tue, 18 May 2021 12:30:41 +0000
Message-ID: <123466.rc634330281@nixpkgs.nixlore.dev>
In-Reply-To: <123466.rc634303397@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.rc634303397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r634330281
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
> @@ -12,15 +12,12 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [
>      "NIXOS=1" "INSTALL=install" "BINDIR=$(out)/sbin"
> -    "SYSTEMD_DIR=$(out)/lib/systemd/system"

Yeah. Unfortunately the original change was kind of opaque and didn't have any tests either - so I'm not really sure whether those are doing anything helpful anyway ... (see below)
