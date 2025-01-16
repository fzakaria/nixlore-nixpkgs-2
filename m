From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Thu, 16 Jan 2025 18:46:40 +0000
Message-ID: <122608.c2596475203@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-2596475203
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One pitfall I discovered with this is that while layers are content-addressed in a remote docker registry, the [layer order does matter](https://github.com/NixOS/nixpkgs/issues/53515) in the `overlay2` driver used to store images locally after `docker load`. Therefore, the order that the nested dicts are flattened to the final layer list is significant. In my examples above, the `subcomponent_in` puts the often-changing `my_app` layer first, which prevents the deduplication of all subsequent layers in local layer storage.
> 
> Unfortunately, the `reverse` op doesn't work on dicts (it gets the keys instead of the values, resulting in an error on the subsequent operation).
> 
> So the best workaround I could come up with is the very hackish
> 
> ```nix
> [
>     ["subcomponent_out" [pkgs.python3]]
>     ["over" "rest" ["pipe" [
>         ["popularity_contest"]
>         ["limit_layers" 100]
>     ]]]
>     ["flatten"]
>     ["map" ["pipe" [ 
>         ["subcomponent_in" [my_app]]
>         ["flatten"]
>         ["reverse"]
>     ]]]
> ]
> ```
> 
> which assumes that `my_app` would be at the end of the list produced by `popularity_contest`.

Thanks for the feedback. Do you have any suggestion for combinators which could help you address it in a better way? I might take a look into it during ocean sprint.
