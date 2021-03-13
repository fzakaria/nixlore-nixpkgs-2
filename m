From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Sat, 13 Mar 2021 00:41:42 +0000
Message-ID: <108414.c797833275@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-797833275
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @worldofpeace that it makes more sense to use UUIDs as primary identifier, rather than the numeric id. The former is inherent to the extension, while the latter is tied to the extension portal.

>     * The UUIDs are a horrible mess, we don't want that as our primary identifiers
> 
>     * All extensions use their human readable name by default.

This makes sense to me, thought maybe I would still index the extension in the JSON file by the UUID and use the human readable name as a second-level mapping.

>     * When a collision occurs, all packages get their name appended with their `pk`, which makes them unique. The old name gets an alias towards the first one.

It is not clear to me what `pk` is and how it would disambiguate the extensions (in the code, `pk` seems to refer to GNOME version but the name is still unclear).

In some cases, we might even not want to expose the duplicates by a human readable name, since many of those are long abandoned extensions that now live as forks. UUIDs might be sufficient to access them if someone really wants to.

>     * That alias can easily be overridden in an overlay. Maybe we will already use that for maintenance purposes (I think there are circumstances in which it is fine to swap out user's extensions). This as topic for a later day though.

Yeah, with the two level structure, that will be easy. We will probably still need some hand curation to weed out the abandoneds anyway.

>     * An alternative is to have all extensions with the ID and always create an alias to the first one with a specific name. maralorn was against it because it would effectively duplicate the items in the list for nothing.

I am for this but with separate lists and UUIDs instead.

---

Also, it would be nice to flesh out how the custom packaging fits into this a bit more. For example: https://github.com/NixOS/nixpkgs/blob/2a2df0501977b8187bac2a16ae2636c4b2a5f138/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix

And I am still not sure about having separate `gnomeXYExtensions` rather than just exposing the latest (since we don’t want to have multiple GNOME Shell versions in Nixpkgs). And custom packages will not be compatible with that scheme either.
