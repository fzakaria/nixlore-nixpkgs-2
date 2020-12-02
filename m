From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.fakeNss: init
Date: Wed, 02 Dec 2020 11:45:58 +0000
Message-ID: <105685.rc534105033@nixpkgs.nixlore.dev>
In-Reply-To: <105685.patch.e054694925bc@nixpkgs.nixlore.dev>
References: <105685@nixpkgs.nixlore.dev> <105685.patch.e054694925bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105685#discussion_r534105033
X-GitHub-Login: andir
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

That shell entry is likely bogus as not every container has `/bin/sh`. Same is true for the home directories of the two users.
