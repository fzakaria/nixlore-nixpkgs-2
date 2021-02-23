From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Tue, 23 Feb 2021 17:45:57 +0000
Message-ID: <108414.c784382121@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-784382121
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Primary keys

Let's get #⁠3 out of the way first. Every extension has multiple unique identifiers. The UUID is one, and the number at the end of a name is one as well. I chose the `$name-$number` schema because because it can literally be copied out of the extension's URL and it's better to read IMO. But in the end, I don't really care. We can easily switch to another primary key, I'd be even fine with both. The only thing I don't want is manual names, or some other manual maintenance overhead.

## Maintenance

Speaking of which, as long as there is little to no manual overhead to the individual extensions, I'd be willing to maintain them all.

> How the builder works is not going to be, and I don't expect it to be, enough for every package to work in nixos

The extensions are installed exactly the way as it would be done through Gnome UI. And except for those that do some platform-specific magic foo (I haven't encountered any yet), all those that work on "normal" Gnome should work as well. But I agree that we need some kind of override mechanism for custom packaging.

## Moving on

I propose to implement the following things:

- Make `buildGnomeExtension` overrideable. All custom packaging needs can be done in the `default.nix` by overriding the specified extensions. In heavy cases, we can completely overwrite the derivation with custom packaging.
- The blocklist can be implemented by overriding the `broken` attribute of the affected extensions.
- I don't quite see what the allow list is good for. I think the number of up to date Gnome extensions will be manageable in the foreseeable future. As Nix evaluation is inherently lazy, overwritten extensions simply won't be evaluated.

An alternative proposal would be to only package the `buildGnomeExtension` and the JSON index together with some convenience tooling, so that everybody effectively assembles the parts themselves. I'm slightly against this, but at least it would solve the "communicate that things may break" issue.
