From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Thu, 04 Nov 2021 19:37:39 +0000
Message-ID: <144590.c961357886@nixpkgs.nixlore.dev>
In-Reply-To: <144590@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-961357886
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Previously, the test would test the scripted network backend, even when executing nix-build -A nixosTests.networking.networkd.routes.

Thank you! It seems I had forgotten about networkd when implementing this.

I checked all the options for typos and mismatch and they look ok, however I noticed something:
`Metric`, `PreferredSource`, `Protocol`, `Scope`, `Source` and `Table` are technically not route options, in the sense used in the manual:
  > Other route options. See the symbol OPTIONS in the ip-route(8) manual page for the details.

I think they still work due to the syntax of `ip route add` and the way we build the command, but I haven't checked yet. In any case, the description needs to be reworded.

> The default type is unicast for both. As you can see, in this case iproute sets the scope to link while networkd sets it to global.

Uhm, I'm not sure how to deal with this. Should we pick and enforce the same default or leave it ambiguous? Either way, it should be documented.
