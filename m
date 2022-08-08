From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Mon, 08 Aug 2022 13:45:41 +0000
Message-ID: <185234.c1208152489@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1208152489
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `definition` (possibility 1)

I intend for us to make a choice what it will be, not to preserve all possibilities here. (will edit)

> and I still think it's cursed by knowledge of PLT and implementation details.

This seems to be a side effect of coming up with accurate definitions. I don't see how we can judge the quality of the terminology without diving into all the intricacies. Without doing this, we won't know if we're creating more ambiguities by our renames.

The goal is for the new vocabulary to be more understandable _without_ reading the definitions. The definitions themselves will not be a showcase of how intuitive the new terminology is. That's not their purpose. Their purpose is to avoid ambiguities and serve as reference documentation for the module system itself later.

> definition -> configuration

I'm inclined to use the full word _configuration_ for the "sum of all modules" as represented by the example of `/etc/nixos/configuration.nix`. Ideally we'd have another unambiguous term for this concept (complete configuration? computable configuration? something else?; needs work). It aligns very closely with the other unnamed concept that is the return value of `evalModules` (and therefore also `lib.nixosSystem` and friends).

> What about just saying

For the purpose of discussing ideas, we can "just say" some renames, but for the purpose of evaluating vocabulary, we need to define them accurately. How would you call the concept I called "config value wrapper" based on your suggestion? Would that be a "configuration wrapper"? To me that seems worse because of the ambiguity with configuration as "sum of all modules", although I admit that discriminating meaning based on whether the word is abbreviated is not really sufficient either. I hope we can do better. I'll ask nbp as well.
