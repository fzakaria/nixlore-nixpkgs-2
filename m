From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 14.2.10 -> 15.2.4
Date: Sat, 11 Jul 2020 13:33:21 +0000
Message-ID: <92791.rc453195513@nixpkgs.nixlore.dev>
In-Reply-To: <92791.rc453189098@nixpkgs.nixlore.dev>
References: <92791@nixpkgs.nixlore.dev> <92791.rc453189098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92791#discussion_r453195513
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

@nh2 

I can add a comment with the links on monday.

I figured it out with strace on the mgr threads and noticing that one of them was stuck deep in scipy land. From there, I found the above issues, which upstream doesn't seem terribly keen on fixing, because RHEL/Ubuntu don't use a new enough python/scipy to even experience the problem yet.

As such, I consider the scipy downgrade our best path, because local disk prediction is a potentially nice feature to have, and hopefully upstream will become compatible in time so that we can drop the old scipy. I'll comment to that effect in the pr. :smile:
