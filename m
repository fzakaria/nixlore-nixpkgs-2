From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/beesd: requres mount for the mount point specified
Date: Thu, 30 Dec 2021 00:45:07 +0000
Message-ID: <152246.rc776534781@nixpkgs.nixlore.dev>
In-Reply-To: <152246.patch.4aaa2ba5e621@nixpkgs.nixlore.dev>
References: <152246@nixpkgs.nixlore.dev> <152246.patch.4aaa2ba5e621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152246#discussion_r776534781
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -21,6 +21,8 @@ let
>          <para>
>          This must be in a format usable by findmnt; that could be a key=value
>          pair, or a bare path to a mount point.
> +        We prefer bare paths as then the beesd service will be ordered after
> +        mounting the path itself.

This is a trivial matter, and the change has my :+1: regardless, but personally, I would word this as more like...
```suggestion
        Using bare paths will allow systemd to start the beesd service only
        after mounting the associated path.
```
...to avoid using the "royal we" in a way that could be read as speaking on the reader's behalf.
