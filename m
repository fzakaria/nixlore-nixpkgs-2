From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Wed, 23 Jun 2021 00:47:21 +0000
Message-ID: <123466.rc656675746@nixpkgs.nixlore.dev>
In-Reply-To: <123466.rc634303397@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.rc634303397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r656675746
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
> @@ -12,15 +12,12 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [
>      "NIXOS=1" "INSTALL=install" "BINDIR=$(out)/sbin"
> -    "SYSTEMD_DIR=$(out)/lib/systemd/system"

I really think we should leave this in and then override the upstream units where necessary. I have already pointed out in another comment how this can be achieved... Let me know if any help is needed.
