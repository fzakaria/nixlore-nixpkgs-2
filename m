From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 10 Jun 2025 21:04:29 +0000
Message-ID: <122608.c2960578471@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-2960578471
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h0nIg I’m AFK now, but the following, for example, should work:

```nix
[
    ["subcomponent_in" [my_app]]
    ["over" "rest" ["pipe" [
        ["subcomponent_out" [pkgs.python3]]
        ["over" "rest" ["pipe" [
            ["popularity_contest"]
            ["split_every" 5]
        ]]]
    ]]]
    ["reverse"]
]
```
