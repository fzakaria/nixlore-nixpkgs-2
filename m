From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Sat, 28 May 2022 14:19:20 +0000
Message-ID: <173782.rc884140772@nixpkgs.nixlore.dev>
In-Reply-To: <173782.rc884120695@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev> <173782.rc884120695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#discussion_r884140772
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    meson
> +    ninja
> +    python3.pkgs.wrapPython
> +  ];
> +  propagatedBuildInputs = [
> +    gobject-introspection
> +    python3
> +  ];

Only adding `gobject-introspection.setupHook` to propagatedBuildInputs isn't enough.

It can't find ui files:
```
../data/resources/resources.gresource.xml: Failed to locate ?ui/shortcuts.ui? in any source directory.
```
