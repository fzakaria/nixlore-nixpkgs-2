From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.yq: update, repackage as library, fix tests
Date: Mon, 05 Oct 2020 08:15:59 +0000
Message-ID: <98282.rc499419400@nixpkgs.nixlore.dev>
In-Reply-To: <98282.rc492266145@nixpkgs.nixlore.dev>
References: <98282@nixpkgs.nixlore.dev> <98282.rc492266145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98282#discussion_r499419400
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
> @@ -9,31 +10,40 @@
> [...]
> -   jq
> +   pkgs.jq
>     toml
>    ];
>  
> -  checkPhase = "pytest ./test/test.py";
> +  # tests fails if stdin is not a tty
> +  checkPhase = "echo | script -c 'pytest ./test/test.py'";

Unfortunately, the BSD [script(1)](https://www.freebsd.org/cgi/man.cgi?script(1)) doesn't have the `-c` option causing this to fail on macOS. Probably something like the following is required on macOS:

```
checkPhase = "echo | script typescript pytest ./test/test.py";
```
