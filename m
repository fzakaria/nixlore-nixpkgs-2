From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 14.2.10 -> 15.2.4
Date: Sat, 11 Jul 2020 13:38:40 +0000
Message-ID: <92791.rc453195996@nixpkgs.nixlore.dev>
In-Reply-To: <92791.rc453189098@nixpkgs.nixlore.dev>
References: <92791@nixpkgs.nixlore.dev> <92791.rc453189098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92791#discussion_r453195996
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -83,27 +103,30 @@ let
> [...]
> +    ps.dateutil
> +    ps.jsonpatch
>      ps.pecan
>      ps.prettytable
>      ps.pyjwt
>      ps.webob
>      ps.bcrypt
> +    ps.scipy_1_3

Oh, by the way, currently they don't intend to backport the diskprediction_local disable "hotfix" for the same reasons (RHEL/Ubuntu are unaffected) so the alternative solution would be to patch it in from ceph master which also works, but I don't think that's as nice.

I also expect they will eventually change stance on the backport once more non-RHEL/Ubuntu ceph users upgrade to octopus.
