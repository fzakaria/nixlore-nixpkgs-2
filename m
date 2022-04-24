From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Sun, 24 Apr 2022 19:21:56 +0000
Message-ID: <167220.rc857168315@nixpkgs.nixlore.dev>
In-Reply-To: <167220.patch.3c51f6449706@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.patch.3c51f6449706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r857168315
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,198 @@
> [...]
> +    git reset --hard
> +  '';
> +
> +  # NOTE: Setting exec_prefix=@@YDB_EXEDIR@@, includedir=@@YDB_INCDIR@@
> +  # and libdir=@@YDB_LIBDIR@@ breaks dependent software (YDBRust for
> +  # instance) for some reason.
> +  yottadbPkgConfigTemplate = writeText "yottadb.pc.in" ''
> +prefix=@@YDB_DIST@@

This can be indented normally, using spaces, because the string builder removes the spaces. I think. Maybe verify that…
