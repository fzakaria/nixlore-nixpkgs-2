From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toINI cannot generate files without "sections"
Date: Wed, 30 Dec 2020 18:23:06 +0000
Message-ID: <107491.c752714740@nixpkgs.nixlore.dev>
In-Reply-To: <107491@nixpkgs.nixlore.dev>
References: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491#issuecomment-752714740
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm yeah. Okay what if we do the thing I suggested, but we use @xaverdh's `globalNamespace` idea. So essentially this would turn

```nix
lib.mkMerge [
  { global = "value"; }
  { global.foo = 10; }
]
```

into
```nix
{
  globalSection.global = "value";
  global.foo = 10;
}
```

Which would then both be accessible as `config.services.myService.settings` and be passed to `toINI { globalNamespace = "globalSection"; }` to generate

```ini
global=value

[global]
foo=10
```

The only problems here are that if the user wants to access values from the global section, they need to know the `globalNamespace` value the service module uses. And that the service module needs to choose a `globalNamespace` that's not used by any settings.

We could fix these problems by making the global section be `_global` by default, which is fairly easy to remember and shouldn't conflict with any actual sections.
