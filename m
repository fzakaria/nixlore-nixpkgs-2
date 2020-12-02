From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.fakeNss: init
Date: Wed, 02 Dec 2020 13:35:56 +0000
Message-ID: <105685.rc534170695@nixpkgs.nixlore.dev>
In-Reply-To: <105685.rc534105033@nixpkgs.nixlore.dev>
References: <105685@nixpkgs.nixlore.dev> <105685.rc534105033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105685#discussion_r534170695
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -684,6 +685,23 @@ rec {
> [...]
> +  # Provide a /etc/passwd and /etc/group that contain root and nobody.
> +  # Useful when packaging binaries that insist on using nss to look up
> +  # username/groups (like nginx).
> +  fakeNss = symlinkJoin {
> +    name = "fake-nss";
> +    paths = [
> +      (writeTextDir "etc/passwd" ''
> +        root:x:0:0:root user:/root:/bin/sh

What about `/var/empty` as homedir for both?

I'd like to introduce another attribute with `bin/sh` (and `usr/bin/env`) as a separate derivation, so we don't pull in a shell unconditionally.
