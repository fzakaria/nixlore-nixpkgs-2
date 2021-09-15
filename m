From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Wed, 15 Sep 2021 05:28:33 +0000
Message-ID: <137601.rc708849362@nixpkgs.nixlore.dev>
In-Reply-To: <137601.patch.4687d7523bd0@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev> <137601.patch.4687d7523bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#discussion_r708849362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/nix-nss-open-files.patch b/pkgs/development/libraries/glibc/nix-nss-open-files.patch
> @@ -0,0 +1,36 @@
> [...]
> +index 1db9e46127..6cef6b2f4e 100644
> +--- a/nss/nss_files/files-XXX.c
> ++++ b/nss/nss_files/files-XXX.c
> +@@ -40,6 +40,7 @@
> + #define ENTNAME_r	CONCAT(ENTNAME,_r)
> + 
> + #define DATAFILE	"/etc/" DATABASE
> ++#define NIX_DATAFILE "NIX_etc_" DATABASE

I am not so sure if it is a good idea to do this for all entries yet. Maybe we should start with `/etc/protocols` and `/etc/services` and than expand on demand. So I would propose to define `NIX_DATAFILE` in those files in uppercase `NIX_ETC_PROTOCOLS` and than do an `ifdef NIX_DATAFILE` in `internal_setent`.
