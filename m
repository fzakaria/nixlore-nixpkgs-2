From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: fix emacs packages with new fetchers
Date: Mon, 19 Sep 2022 10:42:42 +0000
Message-ID: <191769.rc974105578@nixpkgs.nixlore.dev>
In-Reply-To: <191769.patch.eff9931ef8ba@nixpkgs.nixlore.dev>
References: <191769@nixpkgs.nixlore.dev> <191769.patch.eff9931ef8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191769#discussion_r974105578
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
> @@ -35,11 +35,24 @@ import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; } ({
> [...]
> +      rev = "c3c535e93d9dc92acd21ebc4b15016b5c3b90e7d";
> +      sha256 = "17z0wbqdd6fspbj43yq8biff6wfggk74xgnaf1xx6ynsp1i74is5";
> +    };
> +
> +    patches = [ ./package-build-dont-use-mtime.patch ];
> +
> +    dontConfigure = true;
> +    dontBuild = true;

if you remove that, does it success? afaik generally don't do that if not really needed.

```diff
-    dontConfigure = true;
-    dontBuild = true;
```
