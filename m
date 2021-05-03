From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.ini: Introduce `listToValue` argument
Date: Mon, 03 May 2021 21:00:04 +0000
Message-ID: <121613.c831530573@nixpkgs.nixlore.dev>
In-Reply-To: <121613@nixpkgs.nixlore.dev>
References: <121613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121613#issuecomment-831530573
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that there was a problem: Empty lists would be generated as well. E.g.

```nix
let
  pkgs = import ./. {};
  format = pkgs.formats.ini {
    listToValue = pkgs.lib.concatMapStringsSep ", " (pkgs.lib.generators.mkValueStringDefault {});
  };
in format.generate "config.ini" {
  foo.bar = [];
}
```

would generate
```ini
[foo]
bar=
```

I now added a commit to handle empty lists by removing the key completely. So this now returns this instead:

```ini
[foo]
```

I think this makes more sense. Does that sound good @andir @dotlambda?
