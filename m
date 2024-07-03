From: "hallowatcher" <hallowatcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Wed, 03 Jul 2024 20:22:36 +0000
Message-ID: <195512.c2207182568@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-2207182568
X-GitHub-Login: hallowatcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If anyone wants to update it in the future, you might, maybe, could, potentially, somewhat... Not sure.. But grep for the following strings, and replace them in the patcher script, like so...
> > ```
> > [nix-shell:~/stash/discord-krisp]$ strings ~/.config/discord/0.0.46/modules/discord_krisp/discord_krisp.node | grep -i KrispInitializeEv
> > _ZN7discord15KrispInitializeEv
> > _ZN7discord15KrispInitializeEv
> > 
> > [nix-shell:~/stash/discord-krisp]$ strings ~/.config/discord/0.0.46/modules/discord_krisp/discord_krisp.node | grep -i IsSignedByDiscord
> > _ZN7discord4util17IsSignedByDiscordERKNSt4__Cr12basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE
> > IsSignedByDiscord
> > _ZN7discord4util17IsSignedByDiscordERKNSt4__Cr12basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE
> > ```
> 
> @hallowatcher did you try to copy the new values from here, into the patcher script?
> 
> ```python
> krisp_initialize_address = symtab.get_symbol_by_name("_ZN7discord15KrispInitializeEv")[0].entry.st_value
> isSignedByDiscord_address = symtab.get_symbol_by_name("_ZN7discord4util17IsSignedByDiscordERKNSt4__Cr12basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE")[0].entry.st_value
> ```
> 
> EDIT: I just closed and opened Discord again, to confirm no new updates, and that it was working.

I meant the Vesktop solution isn't working anymore.

Krisp is working nicely now with the patch script:

![image](https://github.com/NixOS/nixpkgs/assets/6265839/45164218-1549-4d24-8418-8a1b59e5ce19)
