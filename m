From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sacad: init at 2.3.4
Date: Sun, 28 Feb 2021 12:13:23 +0000
Message-ID: <114618.rc584286448@nixpkgs.nixlore.dev>
In-Reply-To: <114618.patch.38ea3741bc5f@nixpkgs.nixlore.dev>
References: <114618@nixpkgs.nixlore.dev> <114618.patch.38ea3741bc5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114618#discussion_r584286448
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web-cache/default.nix b/pkgs/development/python-modules/web-cache/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  # web_cache doesn't have tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Simple Python key-value storage backed up by sqlite3 database";
> +    homepage = "https://github.com/desbma/web_cache";
> +    license = licenses.lgpl21Only;

The licensing is not clear at first glance.

- `setup.py` says [GNU Lesser General Public License v2 or later (LGPLv2+)](https://github.com/desbma/web_cache/blob/master/setup.py#L33)
- Source code entry says [__license__ = "LGPLv2"](https://github.com/desbma/web_cache/blob/master/web_cache/__init__.py#L5)
- License file says [GNU LESSER GENERAL PUBLIC LICENSE Version 2.1](https://github.com/desbma/web_cache/blob/master/LICENSE)
- README says [LGPLv2](https://github.com/desbma/web_cache#license)
- GitHub says `LGPL-2.1 License` (that comes from the license file itself)

For me it looks like that it should be:

```suggestion
    license = licenses.lgpl2Plus;
```

To be sure, ask the upstream project what the actual license is.
