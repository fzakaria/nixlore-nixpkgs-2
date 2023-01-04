From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-bolt: init at 1.16.1
Date: Wed, 04 Jan 2023 15:39:06 +0000
Message-ID: <208906.rc1061613966@nixpkgs.nixlore.dev>
In-Reply-To: <208906.patch.124c83d5b3e8@nixpkgs.nixlore.dev>
References: <208906@nixpkgs.nixlore.dev> <208906.patch.124c83d5b3e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208906#discussion_r1061613966
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boddle/default.nix b/pkgs/development/python-modules/boddle/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pythonImportsCheck = [
> +    "boddle"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Unit testing tool for Python's bottle library";
> +    homepage = "https://github.com/keredson/boddle";
> +    license = licenses.lgpl21;

The `setup.py` says [LGPLv3](https://github.com/keredson/boddle/blob/master/setup.py#L27) and the LICENSE file [LGPLv2.1](https://github.com/keredson/boddle/blob/master/LICENSE).

```suggestion
    license = licenses.lgpl21Only;
```

https://github.com/keredson/boddle/issues/15
