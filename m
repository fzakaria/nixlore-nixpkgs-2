From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Sun, 30 Jan 2022 09:03:02 +0000
Message-ID: <157070.c1025099907@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1025099907
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the primary use case most people run into is removing a thing from a list without redefining the entire list.

Removals are also bad, but for another reason. It's only commutative if you consider the option to consist of two values, a positive and a negative list, that only combine at merge time. When implemented this way, it avoids some of the composability argument, but, it still creates a bad coupling between modules (where a configuration is also a module).

It's better to teach the original module to insert less. That way, the coupling is expressed in high-level terms, making clear why things are the way they are in the original module.
For example an option `virtualisation.qemu.enableVirtIOKeyboard` could be added to solve the problem in the PR description. This has the additional benefit of documenting your use case and allowing the module to take into account what needs to be done for your use case when things change in the future. For instance, the module may need to add another virtual keyboard related option that doesn't work for you. Chances are good that the author of that change will add it inside the `enableVirtIOKeyboard` conditional, so you won't have to debug that in the future.
