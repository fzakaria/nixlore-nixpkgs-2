From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xpaste: init at 1.5
Date: Fri, 18 Nov 2022 11:29:46 +0000
Message-ID: <201602.rc1026331332@nixpkgs.nixlore.dev>
In-Reply-To: <201602.rc1025895491@nixpkgs.nixlore.dev>
References: <201602@nixpkgs.nixlore.dev> <201602.rc1025895491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201602#discussion_r1026331332
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xpaste/default.nix b/pkgs/tools/text/xpaste/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    xlib
> +  ];
> +
> +  # no tests
> +  doCheck = false;

No, upstream does not provide a module which could be imported.
`site-pakckages` does not contain a module in `out/lib/python3.10/site-packages`:

```
ls -la result/lib/python3.10/site-packages
dr-xr-xr-x - root  1 Jan  1970 xpaste-1.5.dist-info
```
