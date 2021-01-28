From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.1 -> 2.0.1
Date: Thu, 28 Jan 2021 12:43:17 +0000
Message-ID: <108272.rc566065012@nixpkgs.nixlore.dev>
In-Reply-To: <108272.patch.e9c8aeb86425@nixpkgs.nixlore.dev>
References: <108272@nixpkgs.nixlore.dev> <108272.patch.e9c8aeb86425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108272#discussion_r566065012
X-GitHub-Login: DIzFer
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

Testing in my excitement revealed nixos-unstable doesn't like this line.

pythonOlderThan seems to exist as pythonOlder, and i had to surround it in parenthesis for it to evaluate.

Does that sound right?
