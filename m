From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Sun, 18 Dec 2022 15:05:08 +0000
Message-ID: <195606.c1356818101@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1356818101
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied the suggested changes however since I have no way of testing darwin, they are mostly done blindly.

> What can I do to help this move forward?

I'll go ahead and invite both you and straight-shoota as collaborators on the origin repo (in-case github hasn't granted you write access as maintainers).

Unrelated, but we should probably also go through the rest of the substitutes to see what's no longer needed, for example I doubt the following is needed considering the linked issue mentions it last occurred on 0.32.1:
```nix
# See https://github.com/crystal-lang/crystal/issues/8629
substituteInPlace spec/std/socket/udp_socket_spec.cr \
  --replace 'it "joins and transmits to multicast groups"' 'pending "joins and transmits to multicast groups"'
```
