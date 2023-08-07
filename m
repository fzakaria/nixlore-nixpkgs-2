From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Mon, 07 Aug 2023 12:33:38 +0000
Message-ID: <245394.c1667773718@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1667773718
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking the trouble of going through this much needed update.

I'm in the process of setting up my first Sourcehut forge, therefore I'm sorry if I won't be able to provide much knowledgeable feedback, but I'll try my best.

It seems that your PR suffers from the same problem as upstream where the `dispatch.sr.ht` service has been deprecated, but its presence in the `services` list triggers a deprecation assertion that is fatal to the build:
https://github.com/NixOS/nixpkgs/blob/818cfdd3c325e9fc725c6ce4dd1046978bbf8ebb/nixos/modules/services/misc/sourcehut/service.nix#L258-L259
Explicitly setting the `services` array is a viable workaround, but it is completely undocumented.

On this note, what about updating the manual with a working example as well, since the one that is written there is no longer valid? Maybe include something like the one in https://github.com/NixOS/nixpkgs/pull/133984. But maybe documentation can be updated as part of a separate PR, depending on how much work this one requires.
