From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Fri, 01 Mar 2024 09:37:07 +0000
Message-ID: <248547.c1972841810@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1972841810
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased onto master and fixed all the nitpicks (I think). Also

@ghost
> Please make this patch _opt-in_.

is now done via a new Nixpkgs `config` option. I.e. if your `~/.config/nixpkgs/config.nix` looks like this:
```
{
  checkMeta = true;
  glibc.withLdFallbackPatch = true;
  # ...
}
```
then
```
$ nix-instantiate ./default.nix -A glibc
/nix/store/<hash>-glibc-ldfallback-2.38-44.drv
```
and the all other derivations from there will use it by default. Ta-da!

Now, I don't care about the Hydra cache (SLNOS patches a lot of the basic stuff, so it's useless for me anyway), hence if you want it to be the default, or you want to make a `pkgsWithLdFallbackPatch` a-la `pkgsMusl` to make it the default there, or you just want some CUDA stuff built with it by default, now the torch of figuring out which of those is the best solution and arguing for it is in your hands.
