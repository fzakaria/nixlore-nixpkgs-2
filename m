From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: Use vampire and eprover from nixpkgs
Date: Sun, 02 Jan 2022 15:03:04 +0000
Message-ID: <153190.rc777221049@nixpkgs.nixlore.dev>
In-Reply-To: <153190.patch.f79b811f2dd6@nixpkgs.nixlore.dev>
References: <153190@nixpkgs.nixlore.dev> <153190.patch.f79b811f2dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153190#discussion_r777221049
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/eprover/default.nix b/pkgs/applications/science/logic/eprover/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--exec-prefix=$(out)"
>      "--man-prefix=$(out)/share/man"
> +    "--enable-ho"

This is unfortunately a breaking change, since it no longer builds the `eprover` binary.

I'm not sure what the best solution here is.  We could add an `enableHO` flag to the derivation, add a `eprover-ho = eprover.override { enableHO = true; };` attribute and have isabelle depend on `eprover-ho`.

Or we could `ln -s eprover-ho eprover` and hope that the first-order support still works the same as before (small performance differences aside).
