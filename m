From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Mon, 29 Mar 2021 22:47:35 +0000
Message-ID: <99063.rc603662190@nixpkgs.nixlore.dev>
In-Reply-To: <99063.rc602925087@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.rc602925087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r603662190
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/genomicsqlite/default.nix b/pkgs/development/libraries/genomicsqlite/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "sqlite_zstd_vfs";
> +    rev = "dadf93e";
> +    sha256 = "1aj2g52dy5j9wbmb2flcms36bsb1z3rjvva8f9dfdr5yg1hfvcx0";
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  pname = "GenomicSQLite";
> +  version = "0.4.0";

I've updated to v0.8.0, but things are more complicated now. There's an additional dependency on sqlite_web_vfs (unknown which specific revision, if any, is required), which itself has an undocumented dependency on readerwriterqueue. Readerwriterqueue at least could be a separate package. I'll try contacting the author to see if zstd (and web) can be built separately.
