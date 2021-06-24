From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Thu, 24 Jun 2021 19:29:21 +0000
Message-ID: <128015.rc658226384@nixpkgs.nixlore.dev>
In-Reply-To: <128015.patch.2bd08c849a77@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.patch.2bd08c849a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r658226384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32067,4 +32067,23 @@ in
> [...]
> +    p4est-sc = p4est-sc-prev3-develop;
> +  };
> +  p4est = p4est-prev3-develop;
> +
> +  p4est-dbg-prev3-develop = callPackage ../development/libraries/p4est {
> +    p4est-sc = p4est-sc-dbg-prev3-develop;
> +  };
> +  p4est-dbg = p4est-dbg-prev3-develop;

```suggestion
  p4est-sc = callPackage ../development/libraries/p4est-sc {
    p4est-sc-debugEnable = false;
  };

  p4est-sc-dbg = callPackage ../development/libraries/p4est-sc { };

  p4est = callPackage ../development/libraries/p4est { };

  p4est-dbg = callPackage ../development/libraries/p4est {
    p4est-sc = p4est-sc-dbg;
  };
```
