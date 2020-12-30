From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toINI cannot generate files without "sections"
Date: Wed, 30 Dec 2020 16:55:19 +0000
Message-ID: <107491.c752689033@nixpkgs.nixlore.dev>
In-Reply-To: <107491@nixpkgs.nixlore.dev>
References: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491#issuecomment-752689033
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am conflicted. I think the `globalNamespace` thing is nice and general, but it's not very convenient to use (requires people to know what the global namespace is called in their case). The `{ keyWithoutSection = "foo"; }` idea is much more convenient, but fails miserably if there's the above-mentioned conflict.

Maybe we could have a mixed solution: The `ini` option type accepts the `{ keyWithoutSection = "foo"; section.keyWithSection = "bar"; }` syntax, but internally it turns it into `{ global.keyWithoutSection = "foo"; sections.section.keyWithSection = "bar"; }` and passes the global section as a separate argument to `toINI`. This then allows encoding
```ini
global=value

[global]
foo=10
```

with

```nix
lib.mkMerge [
  { global = "value"; }
  { global.foo = 10; }
]
```

The disadvantage of this however is that the evaluation result of the `ini`-type option won't match the definitions. So e.g. you'd have to use `config.services.myService.settings.sections.section.keyWithSection` to access a value set to `config.services.myService.settings.section.keyWithSection`. Though this might be fine, it's not a deal-breaker imo.
