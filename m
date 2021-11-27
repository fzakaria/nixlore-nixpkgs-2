From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: provide default value for python3Env
Date: Sat, 27 Nov 2021 20:14:35 +0000
Message-ID: <147241.c980795021@nixpkgs.nixlore.dev>
In-Reply-To: <147241@nixpkgs.nixlore.dev>
References: <147241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147241#issuecomment-980795021
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's clearer to keep a boolean to toggle python3 support (since nix doesn't have haskell's Maybe) instead of checking against null. But then you are right the default for python3env should probably be python3.
```
makeWrapper ${python3Env}/bin/python3 $out/bin/nvim-python3 --unset PYTHONPATH
```
could become
```
makeWrapper ${python3Env.interpreter} $out/bin/nvim-python3 --unset PYTHONPATH
```
too
