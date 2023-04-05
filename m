From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Wed, 05 Apr 2023 11:04:49 +0000
Message-ID: <224366.c1497305283@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1497305283
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both for your responses!

> I think our realistic options for people using the python version of this module at this point are:

It's good that you summarized this. This is taking the discussion in a more productive direction. I think the only solutions that makes sense to me are 3 ("Switch the module to the rust version, which is kinda-sorta backwards compatible") or 4 ("Switch to the module anki --syncserver, which is less backwards compatible"). Deleting the module does not seem like a sensible option to me. Switching to the mostly compatible rust version is definitely better.

I think the most compelling option might be to introduce this change with ankisyncd-rs and then hope that someone packages the official sync server as a separate module. Maybe one of you or one of the Nix `anki` maintainers are interested?

> I can understand that opinion, especially since upstream anki pretty much [requests us to prefer the official syncserver](https://docs.ankiweb.net/sync-server.html) in their docs ("[third party syncservers] are not recommended").
> 
> ... but a preference from an actual user of the module to me seems like a stronger argument than even the upstream recommendation.

For a distribution the size of Nix, I don't think the opinion of a single user is a compelling argument. But I think this one is:

> No, as said above the user configuration is wildly different (anki itself only supports SYNC_USERx env variables with clear text password, while ankisyncd use a database where passwords are stored as hash (salted sha256). Even if that was the only difference, that'd be enough argument for me.

It's unfortunate that this module didn't abstract the credentials as part of the config, because then we might have had a seamless change. But I agree with you, if we made that switch, users would need to update the config to set their password. I think most of the other configuration changes would be seamless though (the module would handle it).

> Yes, yes, sure I didn't word it properly. Nevermind that anki's Cargo.lock is 4849 lines [...] let's just compare the closure size of the new anki and this anki-sync-server-rs output derivations

Fair enough. 1.5 GB vs 42 MB is large enough of a difference to be relevant to this discussion.

> And I've now officially spent more time checking facts and replying here than time it took me to make this package and update the module, I guess I should have just not bothered and I can keep the module in my overlay...

I'm sorry that this has been a frustrating experience for you. I don't have a major stake in this, but I use and benefit from NixOS immensely and try to contribute where I can (which isn't much). My intention was not to make this difficult, but to make the "right" choice. NixOS is a big distribution and used by many people and that community counts on contributors like you to make the right decisions. A few extra hours of discussion and review time can save a lot of time when multiplied across the large and quickly growing user base.

I appreciate you and @euank taking the time to discuss this. As I said above, I think the best option is to move forward with this change for the immediate benefit to users of this module and then in the future introduce a separate module for the official client for those who would prefer that.

Tagging @oxij and @Profpatsch as they are the `anki` maintainers. I think you both could skim the last few comments (likely not necessary to read the whole discussion) and then add input if you have any.
