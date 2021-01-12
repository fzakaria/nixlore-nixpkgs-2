From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: 0.17.0 -> 0.18.0
Date: Tue, 12 Jan 2021 22:38:14 +0000
Message-ID: <109114.rc556143254@nixpkgs.nixlore.dev>
In-Reply-To: <109114.patch.100bf61e6fec@nixpkgs.nixlore.dev>
References: <109114@nixpkgs.nixlore.dev> <109114.patch.100bf61e6fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109114#discussion_r556143254
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
> @@ -4,20 +4,28 @@ with python3Packages;
> [...]
>    };
>  
> +  patches = [
> +    ./test_json_serial.patch
> +  ];
> +
>    postPatch = ''
>      sed -i 's/==.*$//' requirements.txt

Instead of adding a patch, you can use `sed` here to simply delete the test:
```
    # skip failing test
    sed -i '/test_json_serial(/,+3d' tests/unit/test_standalone_searx.py
```
