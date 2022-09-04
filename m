From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boddle: init at 0.2.9
Date: Sun, 04 Sep 2022 10:40:45 +0000
Message-ID: <188832.rc962290819@nixpkgs.nixlore.dev>
In-Reply-To: <188832.patch.61cf07df64fd@nixpkgs.nixlore.dev>
References: <188832@nixpkgs.nixlore.dev> <188832.patch.61cf07df64fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188832#discussion_r962290819
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boddle/default.nix b/pkgs/development/python-modules/boddle/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "boddle";
> +  version = "0.2.9";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "keredson";
> +    repo = pname;
> +    rev = "74413e4c5b39a37ea1694fab07b459ccd2998390";

```suggestion
    # upstream doesn't tag releases
    rev = "74413e4c5b39a37ea1694fab07b459ccd2998390";
```

Suggest you open an issue upstream to suggest they start doing this too. There are a few reasons we dislike pointing at specific commit ids:
 - it's not very transparent - there's no guarantee that the commit you're pointing at is even in one of upstream's branches
 - it doesn't work with auto-updaters
