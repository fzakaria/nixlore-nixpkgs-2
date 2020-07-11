From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 14.2.10 -> 15.2.4
Date: Sat, 11 Jul 2020 12:33:00 +0000
Message-ID: <92791.rc453190706@nixpkgs.nixlore.dev>
In-Reply-To: <92791.rc453189098@nixpkgs.nixlore.dev>
References: <92791@nixpkgs.nixlore.dev> <92791.rc453189098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92791#discussion_r453190706
X-GitHub-Login: johanot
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

Upstream issues are here: https://tracker.ceph.com/issues/42764 and here: https://tracker.ceph.com/issues/45147. AFAIK, the current official upstream solution is to disable the diskprediction_local module if python is >= 3.8 instead of trying to fix the actual problem (https://github.com/ceph/ceph/pull/34846/files), since Python 3.8 is not officially supported. However, @srhb figured that downgrading scipy made diskprediction_local runnable. Better wait for her to give an explanation on that part :)
