From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: add Microsoft account support
Date: Fri, 10 Sep 2021 01:52:20 +0000
Message-ID: <137147.c916568840@nixpkgs.nixlore.dev>
In-Reply-To: <137147@nixpkgs.nixlore.dev>
References: <137147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137147#issuecomment-916568840
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that the Client ID should not be hardcoded. Ideally, MultiMC's derivation would need an argument allowing one to specify their own client ID and have it compiled into the package. If there were to be an "official" client ID for this package, I'd like to reach out to the NixOS foundation and see if they are interested in managing this sort of thing instead of having a client id owned by an individual.

This is the best approach. Please do this.


> Besides, I also think that this whole client id obfuscation charade is ridiculous at best, we could trivially obtain the official MultiMC client ID and use it in this package and there's nothing stopping us technically. The OAuth client ID is certainly not "confidential" as the author claims it is in their repo (as opposed to an OAuth Client Secret for "confidential" OAuth clients for example), this is simply an intimidatory tactic

According to Microsoft's [identity platform terms of use](https://docs.microsoft.com/en-us/legal/microsoft-identity-platform/terms-of-use), the client ID absolutely is confidential and will be blocked if misused:

> ... Microsoft will also assign your Application an “Application ID”. Your Application ID is confidential, and You are required to keep your Application ID secure. Microsoft may reassign Application IDs in Microsoft's sole discretion.

I understand that this is very difficult to accomplish in desktop software, but we have no choice other than to make a best effort attempt to keep the client ID confidential, so I have to ask you to *please* not make the client ID from official builds of MultiMC publicly available. If someone is going to use it outside the official builds, it ought to at least be non-trivial.

As for Nix's own client ID, if you go the route of having the Nix foundation manage their own, you're free to interpret Microsoft's ToS differently and keep said ID confidential or not based on your own interpretation of it, but I'd ask that you respect our interpretation of it, and not leak our own ID.

On a somewhat unrelated note, I'd also like to clarify that MSA is *not* OAuth. It is a bastardized version of OAuth, so some things that apply to OAuth are not the same in this case. I really wish it were OAuth, or that we could just keep using the old authentication system, but we are subject to the whims of Microsoft, and they have decided to implement this stupid new system, so we must do as they say.
