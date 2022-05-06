From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix sile for darwin platforms now that there is a makeBinaryWrapper solution
Date: Fri, 06 May 2022 14:29:32 +0000
Message-ID: <171473.c1119686009@nixpkgs.nixlore.dev>
In-Reply-To: <171473@nixpkgs.nixlore.dev>
References: <171473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171473#issuecomment-1119686009
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it easy to toggle between the plaintext and binary versions ? I think the lua wrapping system is currently broken (at least some stuff is suboptimal) and I rely on the plaintext wrappers a lot to fix the issues.
> 
> I am ok with the idea but I need to learn about implications/how it affects the code. A PR would be nice

makeBinaryWrapper contains these lines in the binary which can be viewed just by opening it in vim for example

```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper /nix/store/jp1y8aw7i87dxqp34wk9caxav179s8li-any-nix-shell-1.2.1/bin/.any-nix-shell-wrapped \
    --inherit-argv0 \
    --prefix 'PATH' ':' '/nix/store/jp1y8aw7i87dxqp34wk9caxav179s8li-any-nix-shell-1.2.1/bin'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```
