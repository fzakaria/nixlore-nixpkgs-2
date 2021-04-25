From: "amanjeev" <amanjeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semiphemeral: init at 0.6
Date: Sun, 25 Apr 2021 21:45:40 +0000
Message-ID: <120619.rc619883487@nixpkgs.nixlore.dev>
In-Reply-To: <120619.patch.281efa265179@nixpkgs.nixlore.dev>
References: <120619@nixpkgs.nixlore.dev> <120619.patch.281efa265179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120619#discussion_r619883487
X-GitHub-Login: amanjeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25795,6 +25795,17 @@ in
> [...]
> +    inherit (python3Packages)
> +    buildPythonApplication
> +    fetchPypi
> +    click
> +    sqlalchemy
> +    flask
> +    tweepy
> +    colorama;

I had to remove these too! Otherwise you get the error 

```
error: anonymous function at /home/aj/proj/nix-nixos/nixpkgs/pkgs/tools/social/twitter/semiphemeral/default.nix:1:1 called with unexpected argument 'buildPythonApplication', at /home/aj/proj/nix-nixos/nixpkgs/lib/customisation.nix:69:16
```
