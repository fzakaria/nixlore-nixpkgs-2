From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add clientOnly / docker-client
Date: Thu, 27 May 2021 09:03:14 +0000
Message-ID: <124561.rc640429260@nixpkgs.nixlore.dev>
In-Reply-To: <124561.patch.fa42a3d56d12@nixpkgs.nixlore.dev>
References: <124561@nixpkgs.nixlore.dev> <124561.patch.fa42a3d56d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124561#discussion_r640429260
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -17,6 +17,7 @@ rec {
>        , btrfs-progs, iptables, e2fsprogs, xz, util-linux, xfsprogs, git
>        , procps, libseccomp
>        , nixosTests
> +      , clientOnly ? false || !stdenv.isLinux

```suggestion
      , clientOnly ? !stdenv.isLinux
```
