From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiptop-py: init at 0.2.8
Date: Tue, 08 Nov 2022 11:32:19 +0000
Message-ID: <199076.rc1016497740@nixpkgs.nixlore.dev>
In-Reply-To: <199076.rc1016484104@nixpkgs.nixlore.dev>
References: <199076@nixpkgs.nixlore.dev> <199076.rc1016484104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199076#discussion_r1016497740
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tiptop-py/default.nix b/pkgs/tools/system/tiptop-py/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Command-line system monitoring tool in the spirit of top";
> +    homepage = "https://github.com/nschloe/tiptop";
> +    license = licenses.mit;
> +    # Use a higher priority to shadow `tiptop` package.
> +    priority = 1;

Failed when set to `5`
```
error: builder for '/nix/store/pyvmprs4p4ak5ab17159hn1h5dwbbznz-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/c7nxr4smp5k6ykksa5dd45l9ayfsmvig-tiptop-py-0.2.8/bin/tiptop' and `/nix/store/29d07n4g2w12mj1n37nnl5b6298pz86n-tiptop-2.3.1/bin/tiptop'
```
