From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hy.withPackages: override meta.mainProgram
Date: Mon, 17 Oct 2022 10:02:01 +0000
Message-ID: <196384.c1280605996@nixpkgs.nixlore.dev>
In-Reply-To: <196384@nixpkgs.nixlore.dev>
References: <196384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196384#issuecomment-1280605996
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was double-checking the meta of `hy.withPackages`. I think it would better to override it with the meta from `hy` itself, since for now we are returning the meta from `python` package. Also set the `name` properly. Something like this:

```nix
{
  withPackages = python-packages:
    (python.withPackages
      (ps: (python-packages ps) ++ [ ps.hy ])).overrideAttrs (old: {
        name = "${hy.name}-env";
        passthru = hy.passthru; # so we can call `(hy.withPackages (_: [])).withPackages`, not that this work as expected though
        meta = hy.meta;
      });
}
```
