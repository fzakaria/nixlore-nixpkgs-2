From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Generated factorio mods
Date: Tue, 09 Jun 2020 12:25:25 +0000
Message-ID: <89799.c641254772@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799#issuecomment-641254772
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your continued contributions! I've recently gotten back into this game and I'm glad someone is enthusiastically updating the nix infrastructure.

Some comments:

>     * I guess we need to handle mods for stable (0.17) and experimental (0.18) factorio. Does it make sense to have factorio-mods and factorio-mods-experimental, similar to factorio and factorio-experimental?

I don't see the harm in this, sounds like stable won't get updated to 0.18 until August when it becomes the 1.0 release. Can always change it again then.

>     * I use sha1 for veriying the downloaded mods. This is nice, because we get the sha1 sum from the mod portal api and I don't need to download all mods for each update but it is also not nice, because it's sha1.

In my opinion, this is much better than the trust-on-first-use model that most of nixpkgs is built around, so no need to change this.

>     * Which mods should be included? I currently added all mods that were in mods.nix before (bob's mods), but I'd like to add angel's mods and maybe some other mods I use.

I'm not opposed to having a massive JSON dump with all the mods, if there is a sufficiently nice programmatic way to get this data. Similar to how the Haskell module infrastructure works. In the grand scheme of things, several thousand mods aren't going to be an issue so long as we have an auto-update script like you have written :)

>     * I currently ignore hidden optional deps (prefixed with "(?)"). I'm not sure if it would make sense to handle them any other way than ignoring them.

Sounds reasonable - what's the rationale for an optional dep to be *hidden*?

>     * Some mods are available on github (e.g. Angel's mods). Does it make sense to build them from source instead of using this "general solution"?

Probably not - I would suggest that this infrastructure works uniformly for every mod.

>     * Where and how do we need to mention the licenses of mods? The mod portal api response contains license names and urls. Most of them are custom licenses, IIRC.

I think each mod should produce a derivation and then the license can be set in the meta attribute.

>     * Recommended dependencies might make sense but AFAIK they are only a concept in texts (e.g. Bob's mods should be used together) and not available from the API. Should we remove them or manually add them to the json (and keep them when updating)?

My suggestion is that you take the JSON API as the single source of truth and bug mod authors to fix their metadata on mods.factorio.com
