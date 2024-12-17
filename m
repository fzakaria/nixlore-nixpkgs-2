From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 17 Dec 2024 00:29:38 +0000
Message-ID: <122608.c2547238615@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-2547238615
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone who has been waiting for this functionality for a long time, I just tried this out -- The pipeline syntax could definitely use more documentation and examples but now that I've wrapped my head around it, it works very well.

A few snippets for common use cases:

#### Flatten python3 and all its dependencies into a single layer as a common base layer, handle other paths like previously

```nix
[
    ["subcomponent_out" [pkgs.python3]]
    ["over" "rest" ["pipe" [
        ["popularity_contest"]
        ["limit_layers" 100]
    ]]]
]
```

#### Force the often-changing custom application code into its own layer

```nix
[
    ["subcomponent_in" [my_app]]
    ["over" "rest" ["pipe" [
        ["popularity_contest"]
        ["limit_layers" 100]
    ]]]
]
```

#### Combining the two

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
]
```


The `["over" "rest" ["pipe" [` and resulting rightward drift is a bit awkward. But in any case, it does what I need it to do, and thanks for finally getting this landed!
