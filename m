From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Sun, 07 Nov 2021 01:10:41 +0000
Message-ID: <141583.rc744187093@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r744187093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "--sysconfdir=/etc"
> +    "--localstatedir=/var"
> +  ];
> +
> +  postInstall = ''
> +    rm -rf $out/etc/rc.d
> +    rm -rf $out/var/lib/preload/preload.state
> +    rm -rf $out/var/log/preload.log

```suggestion
    rm -r $out/etc/rc.d $out/var/lib/preload/preload.state $out/var/log/preload.log
```
