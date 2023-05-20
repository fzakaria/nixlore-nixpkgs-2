From: "ketzacoatl" <ketzacoatl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent does not include integration/plugins
Date: Sat, 20 May 2023 06:19:19 +0000
Message-ID: <222932.c1555680517@nixpkgs.nixlore.dev>
In-Reply-To: <222932@nixpkgs.nixlore.dev>
References: <222932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222932#issuecomment-1555680517
X-GitHub-Login: ketzacoatl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Note that, to get this to run for me, nixpkgs needed an overlay specifying that all packages wanting `python` would get `python3`. 
That looks liked:
```
    pkgs = import nixpkgs {
      overlays = [
        (self: super: {
          python = self.python3; # tell all packages to use python3
        })
      ];
    };
```
It seems that, while `python2` is deprecated and python 3 is "the default", the `python` package maps to `python2`, so a lot of packages effectively default to python 2. Thanks to @NorfairKing for coming up with that workaround.

I haven't yet see the docker integration work, but I've seen the plugins and such install, so that is promising, and it's likely the last bits are in my config to sort out.
