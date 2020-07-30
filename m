From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notifymuch: Init at 0.1
Date: Thu, 30 Jul 2020 21:07:13 +0000
Message-ID: <92797.rc463271701@nixpkgs.nixlore.dev>
In-Reply-To: <92797.patch.5fd9e2e638bc@nixpkgs.nixlore.dev>
References: <92797@nixpkgs.nixlore.dev> <92797.patch.5fd9e2e638bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92797#discussion_r463271701
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifymuch/default.nix b/pkgs/development/python-modules/notifymuch/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  preFixup = ''
> +    echo "wrapper args"
> +    echo "''${makeWrapperArgs[@]}"
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    echo "wrapper args again"
> +    echo "''${makeWrapperArgs[@]}"
> +  '';

```suggestion
    makeWrapperArgs = [ "''${gappsWrapperArgs[@]}" ]
```
