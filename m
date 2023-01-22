From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ocaml packages.megam
Date: Sun, 22 Jan 2023 14:38:45 +0000
Message-ID: <212039.rc1083466759@nixpkgs.nixlore.dev>
In-Reply-To: <212039.rc1083388554@nixpkgs.nixlore.dev>
References: <212039@nixpkgs.nixlore.dev> <212039.rc1083388554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212039#discussion_r1083466759
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
> @@ -20,7 +28,7 @@ stdenv.mkDerivation {
>  
>    makeFlags = [
>      "CAML_INCLUDES=${ocaml}/lib/ocaml/caml"
> -    "WITHBIGARRAY=bigarray.cma"
> +    ("WITHBIGARRAY=" + lib.optionalString (lib.versionOlder ocaml.version "4.08.0") "bigarray.cma")

The version check is no longer necessary if we stick to OCaml 5.0+.
