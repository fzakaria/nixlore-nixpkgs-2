From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.10.0 -> 0.11.1
Date: Thu, 24 Mar 2022 13:16:54 +0000
Message-ID: <162058.rc834295489@nixpkgs.nixlore.dev>
In-Reply-To: <162058.patch.684e2a445dd4@nixpkgs.nixlore.dev>
References: <162058@nixpkgs.nixlore.dev> <162058.patch.684e2a445dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162058#discussion_r834295489
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -17,6 +17,15 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ which ]
>      ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
>  
> +  patches = [
> +    # for darwin
> +    # https://github.com/kristapsdz/lowdown/pull/88
> +    (fetchpatch {
> +      url = "https://github.com/kristapsdz/lowdown/commit/f41ffde6e86e7adaed6bdf5ecf0e0e2a11eb9bd9.diff";

That patch should be conditional to darwin, as it effectively breaks compilation with clang on non darwin, since it assumes clang implies cctools ld.

Apart from that it doesn't even seem to work on darwin?
