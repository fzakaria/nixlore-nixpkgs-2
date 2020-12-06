From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 1.7.5 -> 1.8.7
Date: Sun, 06 Dec 2020 22:13:28 +0000
Message-ID: <106074.c739573401@nixpkgs.nixlore.dev>
In-Reply-To: <106074@nixpkgs.nixlore.dev>
References: <106074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106074#issuecomment-739573401
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think making this optional isn't really necessary, since exporting is a pretty vital function, isn't it? I'd do the texlive differently though, so it's easier to override in case someone wants to use their system `texlive` rather than `scheme-medium`. What do you think?

I think the best solution is to do something like this in `all-packages.nix`:

```nix
   zettlr = callPackage ../applications/misc/zettlr {
    texlive = texlive.combined.scheme-medium;
   };
```
