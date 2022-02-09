From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 09 Feb 2022 14:26:01 +0000
Message-ID: <119942.c1033817029@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1033817029
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in favor of adding more machinery to `stdenv.mkDerivation` and `.override*`, which are already way too complicated and ad hoc. This does not improve discoverability or usability of Nixpkgs (e.g. it doesn't help users discover what can be overriden in a package, and it doesn't help them decide whether to use `.override`, `.overrideAttrs`, `.public.override*` etc). I'm really only on board with switching to something like the NixOS module system (e.g. [Nix modules](https://gist.github.com/edolstra/29ce9d8ea399b703a7023073b0dbc00d) or the Nickel contracts), because that's discoverable and has a consistent override mechanism.

In any case, since this PR proposes a pretty big change in how we write packages, I think it should be discussed in an RFC.
