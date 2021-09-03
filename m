From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib: allow paths in TOML, YAML and JSON
Date: Fri, 03 Sep 2021 16:55:59 +0000
Message-ID: <103920.c912677695@nixpkgs.nixlore.dev>
In-Reply-To: <103920@nixpkgs.nixlore.dev>
References: <103920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103920#issuecomment-912677695
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this caused a weird conflict in my config:

I have a configuration which uses `pkgs.types.yaml`, and ends up merging two files like this:

```nix
{
   services.foo.config.bar = [ "/var/lib/foo" "/var/lib/bar" ];
  # another file..
   services.foo.config.bar = [ "/var/lib/baz" "/var/lib/quux" ];
}
```

This breaks due to `types.path` believing anything that is coercible to a string and starts with a `/` when coerced is a path. This includes: paths, strings, null, int, float, bool, lists of the previous, or having an `outPath` or a `__toString`. This works when there's only one definition (as `merge` doesn't actually cast the object to a path), but even so, it is quite obvious that a `path` type is not the right type for the entire option, as it breaks the behavior of lists being mergable.

An easy solution to this is to reorder the entries, to prefer `(listOf ...)` over `path`, but that seems a bit fragile.
