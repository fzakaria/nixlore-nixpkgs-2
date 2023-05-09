From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Tue, 09 May 2023 16:21:06 +0000
Message-ID: <230900.rc1188846929@nixpkgs.nixlore.dev>
In-Reply-To: <230900.rc1188843818@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev> <230900.rc1188843818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1188846929
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fermyon_spin/default.nix b/pkgs/development/tools/fermyon_spin/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, stdenv
> +, fetchzip
> +, autoPatchelfHook
> +, zlib
> +, gcc-unwrapped
> +}:
> +
> +stdenv.mkDerivation rec {

I also had a source version initially, but there's an issue with the duplicated `git` dependencies within the `Cargo.lock`.
It cannot build it, as those are specified as keys inside of a set.
