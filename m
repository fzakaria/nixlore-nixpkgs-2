From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: 0.14 -> 0.15, add update-script
Date: Mon, 08 Nov 2021 11:12:41 +0000
Message-ID: <140702.rc744624223@nixpkgs.nixlore.dev>
In-Reply-To: <140702.rc727512790@nixpkgs.nixlore.dev>
References: <140702@nixpkgs.nixlore.dev> <140702.rc727512790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140702#discussion_r744624223
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -1,20 +1,26 @@
> [...]
>    doCheck = false;
>  
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;
> +    };
> +  };
> +

I guess, r-ryantm is able to detect new release from GitHub even if the package has no update script thanks to GitHub API. A random example is #144555, if you run this locally:

```
$ nix-shell maintainers/scripts/update.nix --argstr package py3c
```

It will tell you:

```
error: Package with an attribute name `py3c` does not have a `passthru.updateScript` attribute defined.
```

But still r-ryantm is able to open a PR for this. Sorry I don't know Haskell and maybe you can check maybe [here](https://github.com/ryantm/nixpkgs-update/blob/master/src/GH.hs) for how this is done.


And of course if you set a update script for a package, r-ryantm will always run the update script directly instead of figuring out the latest version itself, for example #135202, you will see what "Updates performed" says is different from #144555 ("Ran passthru.UpdateScript" instead of "Version update") although both package fetch their source from GitHub.

And `nix-update-script` is actually calling [nix-update](https://github.com/Mic92/nix-update):

https://github.com/NixOS/nixpkgs/blob/5d7cfc43bba88505c5bba0650dc9f1f4bf69c1b6/pkgs/top-level/all-packages.nix#L112

https://github.com/NixOS/nixpkgs/blob/5d7cfc43bba88505c5bba0650dc9f1f4bf69c1b6/pkgs/common-updater/nix-update.nix#L1-L5

And nix-update itself also supports figure out the latest version of packages from GitHub. I guess keeping the `passthru.updateScript = nix-update-script { attrPath = pname; };` line should be okay, as it will still be useful for people who get used to using `maintainers/scripts/update.nix`.
