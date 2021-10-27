From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber
Date: Wed, 27 Oct 2021 14:54:15 +0000
Message-ID: <106128.c953011328@nixpkgs.nixlore.dev>
In-Reply-To: <106128@nixpkgs.nixlore.dev>
References: <106128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106128#issuecomment-953011328
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would you mind getting that module into nixpkgs now that upstream pipewire is nudging people more towards wireplumber

I could help with that yeah; I probably would start by splitting the module in two for a more minimal initial inclusion. The other half is great for customization but requires mirroring [the upstream config](https://gitlab.freedesktop.org/pipewire/wireplumber/-/tree/master/src/config) in nix, which in addition to being a fair bit of maintenance effort also means committing to a fairly sizeable "api"

> I tried copying your module into my local nixpkgs tree on top of that PR, but ran into a problem

if I had to guess without a stack trace, it's [this line](https://github.com/arcnmx/nixexprs/blob/master/modules/nixos/wireplumber.nix#L215) not playing well with documentation generation; move it from `default` into `config` or something (or just disable `documentation.nixos.enable` for testing purposes)

> we should probably hide or do away with the enable options for the individual session managers

having an enum set the `enable`s seems reasonable enough, though dunno whether I have a real opinion on `services.wireplumber` vs `services.pipewire.wireplumber` - it just feels like enough of its own service to warrant the former to me?
