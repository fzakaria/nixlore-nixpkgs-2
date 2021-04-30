From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Fri, 30 Apr 2021 06:39:03 +0000
Message-ID: <114419.c829877139@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#issuecomment-829877139
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > a module wouldn't even be necessary.
> > > 
> > > 
> > > I think they're still worth having, if only for discoverability in https://search.nixos.org/options
> > 
> > 
> > Keep in mind, it might be nice to have, but every option we add slows down Nix rebuilds, as it has to parse all these expressions :) If we kan K.I.S.S then lets do that, and add them to the nixos wiki instead! :)
> 
> While I agree with KISS and the desire to keep things lean and mean, is cutting probably less than 100 lines from the ~150k lines already in nixos modules worth it? Hard to argue one way or the other without any concrete evidence I suppose. The advantage of having these options it in the codebase rather than the wiki extend beyond discovery too, they're much less likely fall out of date, and it saves people time copy-pasting these from the wiki. If parse time is a real concern then perhaps NixOS could start requiring lesser-used modules (or groups thereof) to be manually `import`ed or something. (getting a bit off the rails here I think)

If they can be added with little to no code, then I don't think there is any reason to clutter up the options namespace. As it seems like most of these would be `appbridges.someservice.enable = true;`, which would be ridiculous.

But that could be taken on a case-by-case basis. It would be nice trying to add some appbridges using this module as-is, to get a feeling of what is really needed etc.
