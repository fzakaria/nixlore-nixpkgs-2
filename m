From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ocaml packages.megam
Date: Sun, 22 Jan 2023 04:19:50 +0000
Message-ID: <212039.rc1083388554@nixpkgs.nixlore.dev>
In-Reply-To: <212039.patch.637880a98ce6@nixpkgs.nixlore.dev>
References: <212039@nixpkgs.nixlore.dev> <212039.patch.637880a98ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212039#discussion_r1083388554
X-GitHub-Login: Et7f3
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

between 4.08.0 and <5 a warning was triggered because of https://github.com/ocaml/ocaml/pull/1685 but the file existed so it builded fine (your PR). It was definitely removed in 5.0 https://github.com/ocaml/ocaml/pull/10896 and thus causing error error.
