From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Sun, 23 May 2021 19:14:01 +0000
Message-ID: <124181.c846610875@nixpkgs.nixlore.dev>
In-Reply-To: <124181@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#issuecomment-846610875
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also because version 2 may still be needed for osmosdr / gqrx support

Actually I'm using this PR with gqrx right now. So the osmosdr / gqrx track seems to work with libsdrplay3 too.

> One problem with the lib.optionals config.allowUnfree [ soapysdrplay ] approach

Yeah, I thought, that could be problematic but wasn't sure on the convention here. The problem i had with overriding `soapysdr-with-plugins` was, that i found no other way to extend the `extraModules` list, that's already there in `all-packages.nix`, instead of replacing it. But also maybe that no as much of an issue, as most people probably have just one or two SDRs and don't need all plugins.
I also thought about putting sth. like an `withSdrplay ? false` argument into `soapysdr-with-plugins`, which one would override to `true` to include the unfree plugin alongside the other ones, but was unable to implement it - i.d.k. if it's even possible.

> We could have both as packages (libsdrplay2, libsdrplay3, soapsdrplay2, soapsdrplay3, etc)

If there is a need / use-case for v2 too, then yes, we could implemented that too and have the major version in the package name. Would you prefer this as part of this same PR or separately? I would give it a try to implement it.

> I may try to test this out but probably won't have time until later this week.

No pressure. It's a hobby project for me too :smile: 
Thanks for your quick response.
