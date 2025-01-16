From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Thu, 16 Jan 2025 20:28:20 +0000
Message-ID: <122608.c2596829791@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-2596829791
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One simple change could be to make `["reverse"]` support dict values by doing something like `dict(reversed(d.items()))` to reverse the iteration order. Applying `["reverse"]` after `subcomponent_in` without `flatten` currently just throws an exception about trying to access a property of a string, I assume because the default iteration of a dict gets the keys and not the values. I think with that change, it would be enough to add `["reverse"]` after my initial example to get `main` (`my_app`) to be flattened after all the layers from `rest`:

```nix
[
    ["subcomponent_in" [my_app]]
    ["over" "rest" ["pipe" [
        ["subcomponent_out" [pkgs.python3]]
        ["over" "rest" ["pipe" [
            ["popularity_contest"]
            ["limit_layers" 100]
        ]]]
    ]]]
    ["reverse"]
]
```

But that also relies on the initial order being `'main', 'rest'` from the order the dict is constructed in subcomponent.py, and that `over` doesn't change the iteration order of a dict -- while there's not really any documentation on any of it now to explicitly guarantee anything, that seems a bit like relying on implementation details.
