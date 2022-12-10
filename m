From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Sat, 10 Dec 2022 22:03:01 +0000
Message-ID: <205543.c1345393641@nixpkgs.nixlore.dev>
In-Reply-To: <205543@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#issuecomment-1345393641
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Do you know how this functionality integrates with the use of openconnect as a CLI client?

So unfortunately, the CLI implements its own open external browser callback.

https://gitlab.com/openconnect/openconnect/-/blob/22395d47ec27f1c98929d225ef18a3deb5a197fb/main.c#L2254-2257

Meaning, it already behaves in way that spawns a browser by default (this only happens when a VPN gateway advertises external browser support). I have mentioned my interest in having this behavior changed with regards to the CLI with an upstream maintainer (Daniel Lenski).

https://gitlab.com/openconnect/openconnect/-/merge_requests/398#note_1045507628

The library, `libopenconnect`, itself uses a default callback different from the CLI where this build change comes into play (though with this change, the library will now behave the same way as the CLI). In my environment, isolated gateways for external browser support are being used to circumvent the issue of not being able to opt out of external browser mode.

https://gitlab.com/openconnect/openconnect/-/blob/22395d47ec27f1c98929d225ef18a3deb5a197fb/hpke.c#L108-120
