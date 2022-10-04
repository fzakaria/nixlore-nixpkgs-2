From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.buildVimPlugin: hard error if called without pname+version
Date: Tue, 04 Oct 2022 21:04:24 +0000
Message-ID: <194069.c1267577047@nixpkgs.nixlore.dev>
In-Reply-To: <194069@nixpkgs.nixlore.dev>
References: <194069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194069#issuecomment-1267577047
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of requiring `pname`/`version` as inputs, can we please just use `lib.getName`/`lib.getVersion` as necessary? The only reason for requiring `pname`/`version` up front that I can think of is worries that future refactoring will reintroduce new references to `drv.pname`/`drv.version`.

If you are intentionally trying to guard against that, we could just synthesize `pname`/`version` for the call to `mkDerivation` if necessary. However, this will mean that the derivation could end up with `version = ""` which is a bit odd, so I'm not terribly fond of this. We could instead provide just `name` + `pname` if the user supplies `pname` alone, which shouldn't cause a problem in `mkDerivation` (at a glance, `mkDerivation` only requires `version` if `pname` is supplied and `name` is not). In this case providing `name` directly is better than providing `version = ""` as the latter will synthesize the name like `"${name}-"`.

This could look something like

```nix
let
  version = attrs.version or (lib.getVersion name);
  drv = stdenv.mkDerivation (attrs
    # allow specifying name or pname alone
    // (if attrs?name then { name = namePrefix + name; }
      else if !attrs?version then { name = namePrefix + attrs.pname; }
      else {})
    // (lib.optionalAttrs (version != "") { inherit version; })
    // {
      # ensure the resulting derivation always has a pname
      pname = namePrefix + attrs.pname or (lib.getName name);
      # …
```

This way the resulting derivation will include `pname` always, but it will be generated from `name` if not otherwise provided. `version` will only be defined if provided or included in `name`, so that way we don't end up with `drv.version == ""` (and so far nobody seems to care about the version of vim plugins).
