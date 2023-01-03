From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 03 Jan 2023 15:26:06 +0000
Message-ID: <202347.rc1060691965@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1060691965
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -204,98 +205,40 @@ in rec {
> [...]
> -  unpack = stdenv.mkDerivation (bootstrapFiles // {
> -    name = "unpack";
> -
> -    # This is by necessity a near-duplicate of unpack-bootstrap-tools.sh. If we refer to it directly,
> -    # we can't make any changes to it due to our testing stdenv depending on it. Think of this as the
> -    # unpack-bootstrap-tools.sh for the next round of bootstrap tools.
> -    # TODO: think through alternate designs, such as hosting this script as an output of the process.
> -    buildCommand = ''

I moved this to a file with `-next` suffix. The idea is that the regular file (without suffix) should always be identical when we finish a change, and it is much easier to diff the two.
