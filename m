From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.irctokens: 2.0.1 -> 2.0.2, python3Packages.ircstates: 0.11.8 -> 0.12.1, python3Packages.ircrobots: 0.4.6 -> 0.6.6
Date: Thu, 17 Aug 2023 14:56:50 +0000
Message-ID: <249740.rc1297348444@nixpkgs.nixlore.dev>
In-Reply-To: <249740.patch.7ebafb8972f3@nixpkgs.nixlore.dev>
References: <249740@nixpkgs.nixlore.dev> <249740.patch.7ebafb8972f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249740#discussion_r1297348444
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ircrobots/default.nix b/pkgs/development/python-modules/ircrobots/default.nix
> @@ -13,21 +13,19 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "jesopo";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-+BrS1+ZkgwT/qvqD0PwRZi2LF+31biS738SzKH1dy7w=";
> +    sha256 = "111383anz834kc9mhmi0yvsvc95qfj0xw17v95vp1pqn973v6n56";

```
❯ nix hash to-sri --type sha256 111383anz834kc9mhmi0yvsvc95qfj0xw17v95vp1pqn973v6n56
sha256-plizx0kW33B3SfsE3oF0uCS29fYgVlgTm2Sgb9VAI4Q=
```

Let's make sure we use `hash` everywhere. We actively migrate towards it in python-modules.
