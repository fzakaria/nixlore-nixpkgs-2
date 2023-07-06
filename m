From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mk-python-derivation: fix passthru.updateScript being merged into the derivation
Date: Thu, 06 Jul 2023 13:43:34 +0000
Message-ID: <241922.c1623707580@nixpkgs.nixlore.dev>
In-Reply-To: <241922@nixpkgs.nixlore.dev>
References: <241922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241922#issuecomment-1623707580
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix-repl> pdm.updateScript
> error: attribute 'updateScript' missing
> ```

I do not think this will work. The attributes in `passthru` are expected to be exposed in the package. Various update tools also expect `pkg.updateScript` to exist.

Maybe something like

```nix
if disabled then
  throw …
else
  self.overrideAttrs (attrs: {
    passthru = lib.recursiveUpdate passthru attrs.passthru;
  })
```

instead of `lib.extendDerivation`?
