From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Mon, 28 Sep 2020 10:16:07 +0000
Message-ID: <98734.rc495833950@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495833950
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1482,29 +1482,29 @@ If you need to change a package's attribute(s) from `configuration.nix` you coul
> [...]
>          });
>        };
>      };
>    };
>  ```
>  
> -`pythonPackages.zerobin` is now globally overridden. All packages and also the
> -`zerobin` NixOS service use the new definition. Note that `python-super` refers

It might be worth preserving the mention that NixOS services will also inherit overrides, if there's a Python package that's also used in a NixOS service and we can use that instead of scipy.

Looking at `git grep -E "ExecStart.*python.?Packages\." -- nixos/modules/` .. twisted can be a candidate.

```
nixos/modules/services/monitoring/graphite.nix:          ExecStart = "${pkgs.python3Packages.twisted}/bin/twistd ${carbonOpts name}";
```

Both graphite and twisted will probably be around for a while.
