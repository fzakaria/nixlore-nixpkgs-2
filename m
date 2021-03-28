From: "ianthehenry" <ianthehenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of mercurial aborts with assertion failed (size_ < capacity_) in attr-set.hh
Date: Sun, 28 Mar 2021 23:08:56 +0000
Message-ID: <112465.c808975032@nixpkgs.nixlore.dev>
In-Reply-To: <112465@nixpkgs.nixlore.dev>
References: <112465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112465#issuecomment-808975032
X-GitHub-Login: ianthehenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an alternative workaround that doesn't require switching channels, you can do this:

```
$ cat ~/.config/nixpkgs/config.nix
{
  packageOverrides = pkgs: with pkgs; {
      mercurialHack = pkgs.buildEnv {
        name = "mercurial-workaround";
        paths = [ mercurial ];
      };
    };
}
```

Then `nix-env -iA nixpkgs.mercurialHack` instead of `nixpkgs.mercurial`.
