From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-multicodec: init at 0.2.1
Date: Tue, 09 Feb 2021 16:01:05 +0000
Message-ID: <112518.rc573012330@nixpkgs.nixlore.dev>
In-Reply-To: <112518.rc572909100@nixpkgs.nixlore.dev>
References: <112518@nixpkgs.nixlore.dev> <112518.rc572909100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112518#discussion_r573012330
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-multicodec/default.nix b/pkgs/development/python-modules/py-multicodec/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  patches = [
> +    # Error without this patch:
> +    # Failed: [pytest] section in setup.cfg files is no longer supported, change to [tool:pytest] instead.
> +    ./pytest.patch
> +  ];
> +
> +  dontConfigure = true;

It reduces the build output by two lines:
```
configuring
no configure script, doing nothing
```
But I don't really care either way, so I removed `dontConfigure` again.
