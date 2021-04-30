From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fastnlo_toolkit: 2.3.1pre-2402 -> 2.3.1pre-2411, enable python, rename
Date: Fri, 30 Apr 2021 12:59:15 +0000
Message-ID: <120524.rc623857680@nixpkgs.nixlore.dev>
In-Reply-To: <120524.rc621542599@nixpkgs.nixlore.dev>
References: <120524@nixpkgs.nixlore.dev> <120524.rc621542599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120524#discussion_r623857680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -1,38 +1,42 @@
> [...]
>      lhapdf
> -    python2
> -    root
>      yoda
> -  ];
> +  ] ++ lib.optionals withPython ([
> +    python
> +  ] ++ lib.optional python.isPy3k ncurses);

Now it should be right. We should use the simplified variant because apparently it is easily missed.
