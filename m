From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 14.2.10 -> 15.2.4
Date: Sat, 11 Jul 2020 12:13:35 +0000
Message-ID: <92791.rc453189098@nixpkgs.nixlore.dev>
In-Reply-To: <92791.patch.7994b9405793@nixpkgs.nixlore.dev>
References: <92791@nixpkgs.nixlore.dev> <92791.patch.7994b9405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92791#discussion_r453189098
X-GitHub-Login: nh2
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

From the PR description:

> ceph-mgr hangs during startup due to incompatibility with newer scipy versions, thus the version downgrade. Thanks @srhb.

Please put a comment on this here. What is known about this bug? Is there an upstream issue?

I tried to upgrade our Ceph (packaged via a separate derivation), noticed the `ceph-mgr` hang, but did not figure out how to fix it. How did you find out @srhb?
