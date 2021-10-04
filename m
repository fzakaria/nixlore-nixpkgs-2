From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix doesn't use .npmrc settings
Date: Mon, 04 Oct 2021 18:11:50 +0000
Message-ID: <139227.c933730913@nixpkgs.nixlore.dev>
In-Reply-To: <139227@nixpkgs.nixlore.dev>
References: <139227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139227#issuecomment-933730913
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually found an alternate solution to this issue than using `builtins.fetchurl` and a global netrc file. `pkgs.fetchurl` actually supports `curlOpts`, which allows me to pass headers to the request. At the moment, this means generating `yarn.nix` manually with yarn2nix, then my fontawesome dependencies look like this:

```nix
    {
      name = "https___npm.fontawesome.com__fortawesome_free_brands_svg_icons___5.15.4_free_brands_svg_icons_5.15.4.tgz";
      path = fetchurl {
        name = "https___npm.fontawesome.com__fortawesome_free_brands_svg_icons___5.15.4_free_brands_svg_icons_5.15.4.tgz";
        url  = "https://npm.fontawesome.com/@fortawesome/free-brands-svg-icons/-/5.15.4/free-brands-svg-icons-5.15.4.tgz";
        sha1 = "ec8a44dd383bcdd58aa7d1c96f38251e6fec9733";
        curlOpts = ''-K ${./.fontawesome}'';
      };
    }
```

And my `.fontawesome` file looks like this:

```
-H "Authorization: Bearer XXXXX"
```

With this method, I can either encrypt the file with agenix or live with it being in the store, but at least I can do it. Now, to make this particular solution work directly from `yarn.lock`, I just need a way to add extra options to specific dependency fetchurl calls during yarn2nix. Alternatively, to pass in an alternate `fetchurl` field.
