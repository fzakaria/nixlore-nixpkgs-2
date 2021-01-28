From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.1 -> 2.0.1
Date: Thu, 28 Jan 2021 13:56:43 +0000
Message-ID: <108272.rc566112393@nixpkgs.nixlore.dev>
In-Reply-To: <108272.rc566065012@nixpkgs.nixlore.dev>
References: <108272@nixpkgs.nixlore.dev> <108272.rc566065012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108272#discussion_r566112393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -55,13 +67,17 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
> [...]
>      # scripts and userscripts libs
>      tldextract beautifulsoup4
>      pyreadability pykeepass stem
> -  ];
> +    # extensive ad blocking
> +    adblock
> +  ]
> +    ++ lib.optional pythonOlderThan "3.9" importlib-resources

```suggestion
    ++ lib.optional (pythonOlder "3.9") importlib-resources
```
