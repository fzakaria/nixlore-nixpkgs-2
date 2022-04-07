From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 07 Apr 2022 11:07:50 +0000
Message-ID: <166858.rc845007017@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r845007017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/lxd.nix b/pkgs/tools/admin/lxd/lxd.nix
> @@ -0,0 +1,46 @@
> [...]
> +      --replace "/usr/share/misc/usb.ids" "${hwdata}/share/hwdata/usb.ids"
> +  '';
> +
> +  preBuild = ''
> +    # required for go-dqlite. See: https://github.com/lxc/lxd/pull/8939
> +    export CGO_LDFLAGS_ALLOW="(-Wl,-wrap,pthread_create)|(-Wl,-z,now)"
> +
> +    makeFlagsArray+=("-tags libsqlite3")

Please use tags attribute instead.
