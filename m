From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.altair: 4.2.2 -> 5.0.1
Date: Thu, 20 Jul 2023 15:05:13 +0000
Message-ID: <237915.rc1269599756@nixpkgs.nixlore.dev>
In-Reply-To: <237915.patch.a04b5cf56e0f@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev> <237915.patch.a04b5cf56e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915#discussion_r1269599756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -1,62 +1,70 @@
> [...]
>      numpy
>      pandas
> -    six
>      toolz
> -    jinja2
> -  ] ++ lib.optionals (pythonOlder "3.5") [ typing ];
> +  ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ]
> +    ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];

```suggestion
  ] ++ lib.optional (pythonOlder "3.8") importlib-metadata
    ++ lib.optional (pythonOlder "3.11") typing-extensions;
```
nit
