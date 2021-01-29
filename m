From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.1 -> 2.0.1
Date: Fri, 29 Jan 2021 00:06:31 +0000
Message-ID: <108272.rc566491942@nixpkgs.nixlore.dev>
In-Reply-To: <108272.rc566483042@nixpkgs.nixlore.dev>
References: <108272@nixpkgs.nixlore.dev> <108272.rc566483042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108272#discussion_r566491942
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -55,13 +55,16 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
> [...]
>      # scripts and userscripts libs
>      tldextract beautifulsoup4
>      pyreadability pykeepass stem
> -  ];
> +    # extensive ad blocking
> +    adblock
> +  ]
> +    ++ lib.optional (pythonOlder "3.9") importlib-resources

Why should I change this?
