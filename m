From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Wed, 13 Oct 2021 22:43:07 +0000
Message-ID: <141583.rc728499013@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r728499013
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    "--sysconfdir=/etc"
> +    "--localstatedir=/var"
> +  ];
> +
> +  postInstall = ''
> +    rm -rf ${placeholder "out"}/etc/rc.d                                        
> +    rm -rf ${placeholder "out"}/var/lib/preload/preload.state                                       
> +    rm -rf ${placeholder "out"}/var/log/preload.log

```suggestion
    rm -rf $out/etc/rc.d                                        
    rm -rf $out/var/lib/preload/preload.state                                       
    rm -rf $out/var/log/preload.log
```
