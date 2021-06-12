From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {box2d,liblangtag}: enable on darwin
Date: Sat, 12 Jun 2021 12:45:03 +0000
Message-ID: <126643.rc650388885@nixpkgs.nixlore.dev>
In-Reply-To: <126643.patch.36a4ae8c05f4@nixpkgs.nixlore.dev>
References: <126643@nixpkgs.nixlore.dev> <126643.patch.36a4ae8c05f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126643#discussion_r650388885
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblangtag/default.nix b/pkgs/development/libraries/liblangtag/default.nix
> @@ -1,16 +1,15 @@
> [...]
> -  src = fetchFromBitbucket {
> -    owner = "tagoh";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "10rycs8xrxzf9frzalv3qx8cs1jcildhrr4imzxdmr9f4l585z96";
> +  # Artifact tarball contains lt-localealias.h needed for darwin
> +  src = fetchurl {
> +    url = "https://bitbucket.org/tagoh/liblangtag/downloads/liblangtag-0.6.3.tar.bz2";

Maybe use variable expansion to make sure version is in sync?
