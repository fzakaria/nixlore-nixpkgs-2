From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pidgin: 2.13.0 -> 2.14.6
Date: Wed, 14 Jul 2021 07:26:56 +0000
Message-ID: <129962.rc669359925@nixpkgs.nixlore.dev>
In-Reply-To: <129962.rc669229300@nixpkgs.nixlore.dev>
References: <129962@nixpkgs.nixlore.dev> <129962.rc669229300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129962#discussion_r669359925
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnt/default.nix b/pkgs/development/libraries/libgnt/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "1n2bxg0ignn53c08cp69pj4sdg53kwlqn23rincyjmpr327fdhsy";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ]
> +    ++ lib.optionals buildDocs [ gtk-doc docbook-xsl-nons ];
> +
> +  # python2 is optional but Pidgin does depend on it (and python3 won't be accepted in 2.x)
> +  buildInputs = [ glib ncurses libxml2 python2 ];

Thank you for spotting this. I just semi-blindly cherry-picket this.  
As per https://keep.imfreedom.org/libgnt/libgnt it should be Python 3.x . But when I switched to 3.x I'm getting:

```
Run-time dependency python2 found: NO (tried pkgconfig and cmake)
```

Maybe it works because scripts are still compatible between 2.x and 3.x or because it actually not used until particular plugins installed.  
The only reference to finch and Python I found is [here](https://keep.imfreedom.org/pidgin/pidgin/file/7f87a83083b0bb4f4e87d0b3f26ad6d86d7a3108/ChangeLog#l394). Their web interface is unusable for tracing back to commit in order to figure out what exactly was done there.

P.S. It seems that [Pidgin depends on Python 3.x directly for code generation](https://keep.imfreedom.org/pidgin/pidgin/file/7f87a83083b0bb4f4e87d0b3f26ad6d86d7a3108/configure.ac#l1435) and for [DBus scripts](https://keep.imfreedom.org/pidgin/pidgin/file/7f87a83083b0bb4f4e87d0b3f26ad6d86d7a3108/ChangeLog#l59) in run-time.
